From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt6: permissions not properly linked on darwin
Date: Thu, 11 Jun 2026 23:18:46 +0000
Message-ID: <530884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530884
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Disclosure: I've worked on this bug for... nearly a near now, and as a hobbyist it was above my head. I had help from ChatGPT Pro 5.2-5.5, Claude Opus, and eventually Claude Fable in finally determining a cause and solution. This issue has been written by hand based on my understanding of the issue.

On Darwin, Qt should automatically determine need for permissions plugins based on the contents of an app's Info.plist, but this is failing in nix due to two significant issues:
1. `PlistBuddy` from `xcbuild` is case-sensitive (in contrast to macos's native `PlistBuddy`) and so it fails with the `-c print` (as opposed to `-c Print`) from qt's `permissions.prf`, which makes qt fail to generate `$appname_plugin_import.cpp` and cause the appropriate permissions to be linked
2. Fixing the first issue reveals the next issue: a build failure because the QT plugins path for static plugins isn't properly built in `mkspecs/features/qt.prf`, resulting in e.g. `> clang++: error: no such file or directory: '/nix/store/hf3xciirv7m7j08jbxsbi0ayrarfvy1y-qtbase-6.11.0//permissions/libqdarwinbluetoothpermission.a'` -- note the `//` -- because `fixQtBuiltinPaths` references the shell variables `qtPluginPrefix` (and `qtQmlPrefix`) which are defined for downstream packages in the qt setup hook, but not at this point.

Repro for the first issue:
```console
$ cat <<'EOF' > Info.plist
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>l</key>
    <string>Demo: request Bluetooth permission</string>
</dict>
</plist>
EOF
$ /usr/libexec/PlistBuddy -c 'print NSBluetoothAlwaysUsageDescription' Info.plist
Demo: request Bluetooth permission
$ /usr/libexec/PlistBuddy -c 'Print NSBluetoothAlwaysUsageDescription' Info.plist
Demo: request Bluetooth permission
$ nix shell nixpkgs#xcbuild -c PlistBuddy -c 'print NSBluetoothAlwaysUsageDescription' Info.plist
Unrecognized command: print
$ nix shell nixpkgs#xcbuild -c PlistBuddy -c 'Print NSBluetoothAlwaysUsageDescription' Info.plist
"Demo: request Bluetooth permission"
```
The `PlistBuddy -c print` command is found here:
```console
$ cat $(nix build --no-link --print-out-paths nixpkgs#qt6.qtbase)/mkspecs/features/permissions.prf  
isEmpty(QMAKE_INFO_PLIST): \
    return()

plist_path = $$absolute_path($$QMAKE_INFO_PLIST, $$_PRO_FILE_PWD_)

!exists($$plist_path): \
    return()

for(plugin, QT_PLUGINS) {
    !equals(QT_PLUGIN.$${plugin}.TYPE, permissions): \
        next()

    usage_descriptions = $$eval(QT_PLUGIN.$${plugin}.usage_descriptions)

    found_usage_description = false
    for(usage_description_key, usage_descriptions) {
        usage_description = $$system("/nix/store/6k0xx9g14x2v1z2fszlgmy8w1apdva82-xcbuild-0.1.1-unstable-2019-11-20/bin/PlistBuddy" \
            "-c 'print $$usage_description_key' $$plist_path 2>/dev/null", \
            singleLine, exit_code)

        !equals(exit_code, 0): \
            next()

        !isEmpty(usage_description) {
            found_usage_description = true
            break()
        }
    }

    !$$found_usage_description: \
        next()

    request_flag = $$eval(QT_PLUGIN.$${plugin}.request_flag)

    QTPLUGIN += $$plugin
    QMAKE_LFLAGS += $$request_flag

    QMAKE_INTERNAL_INCLUDED_FILES *= $$QMAKE_INFO_PLIST
}
```
Evidence for the second issue:
```
$ rg 'plug_path = /nix/store' $(nix build --no-link --print-out-paths nixpkgs#qt6.qtbase)/mkspecs/features/qt.prf
182:                plug_path = /nix/store/hf3xciirv7m7j08jbxsbi0ayrarfvy1y-qtbase-6.11.0/
```
### Steps to reproduce

My attempt for a single-file repro for both issues:
```nix
with (import <nixpkgs> { });

stdenv.mkDerivation {
  pname = "bt-demo";
  version = "0.0.1";

  dontUnpack = true;

  nativeBuildInputs = with qt6; [
    qmake
    wrapQtAppsHook
  ];

  buildInputs = [ qt6.qtconnectivity ];

  preConfigure = ''
    cat >> btdemo.pro <<EOF
    TEMPLATE = app
    QT += core bluetooth
    QMAKE_INFO_PLIST = ./Info.plist
    SOURCES += main.cpp

    ###########
    ## REPRO ##
    #
    # Step 1:
    # with this file unchanged, `nix-build`
    # note that the build succeeds, but if you run the resulting binary, you see
    # qt.permissions: Could not find permission plugin for QBluetoothPermission. Please make sure you have included the required usage description in your Info.plist
    # permission status: 2
    #
    # Step 2:
    # change `doCheck` to `true` and `nix-build --keep-failed`
    # in the failed build folder, note that `btdemo_plugin_import.cpp` has not been generated
    #
    # Step 3:
    # Uncomment below, which forces the plugin to be linked in the same way that should happen
    # automatically when `Info.plist` contains `NSBluetoothAlwaysUsageDescription`.
    # After `nix-build --keep-failed`, note that `btdemo_plugin_import.cpp` has now been
    # automatically generated in the failed build folder (progress!)
    # however we now have a failed build with e.g.
    # no such file or directory: '/nix/store/hf3xciirv7m7j08jbxsbi0ayrarfvy1y-qtbase-6.11.0//permissions/libqdarwinbluetoothpermission.a'
    # QTPLUGIN += qdarwinbluetoothpermission
    #
    # Step 4:
    # Uncomment below, which works around the above plugin path issue, and running the
    # resulting binary gives us `permission status: 0`
    # QT_PLUGIN.qdarwinbluetoothpermission.PATH = ${qt6.qtbase}/${qt6.qtbase.qtPluginPrefix}
    EOF

    cat >> Info.plist <<EOF
    <?xml version="1.0" encoding="UTF-8"?>
    <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
    <plist version="1.0">
    <dict>
        <key>NSBluetoothAlwaysUsageDescription</key>
        <string>Demo: request Bluetooth permission</string>
    </dict>
    </plist>
    EOF

    cat >>main.cpp <<EOF
    #include <QCoreApplication>
    #include <QBluetoothPermission>

    int main(int argc, char *argv[]) {
        QCoreApplication app(argc, argv);
        QBluetoothPermission perm;
        int status = (int)app.checkPermission(perm);
        qDebug("permission status: %d", status);
        return status;
    }
    EOF
  '';

  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin
    cp btdemo.app/Contents/MacOS/btdemo $out/bin
    runHook postInstall
  '';

  doCheck = false;
  checkPhase = ''
    test -f btdemo_plugin_import.cpp
    nm btdemo.app/Contents/MacOS/btdemo |
      grep qt_static_plugin_QDarwinBluetoothPermissionPlugin
  '';
}
```
### Expected behaviour

On Darwin, having `NSBluetoothAlwaysUsageDescription` present in `Info.plist` should properly invoke the required permission plugin linkage on darwin, as is standard for Qt development.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.7+1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/wz6pw7bm0qmj0j6n8i2craddlhj662l5-source`

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

@NickCao
@LunNova
@wegank (<- appears to have contributed the darwin for qt6, thank you!)
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/530884
