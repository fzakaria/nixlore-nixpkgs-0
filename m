From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubiswitch: 0.18 -> 0.19
Date: Fri, 27 Nov 2026 11:10:28 +0000
Message-ID: <592947.c7216766423@nixpkgs.nixlore.dev>
In-Reply-To: <592947@nixpkgs.nixlore.dev>
References: <592947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592947#issuecomment-7216766423
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix shell nixpkgs#nix-info --command nix-info --markdown
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.7.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.21.5) 2.34.8`
 - nixpkgs: `/nix/store/zakqk45ps6q9s4fjnjqkvp8hdnhkgd5f-source`
```

```console
$ result=$(nix-build --no-out-link --expr 'with import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/refs/pull/592947/head.tar.gz") {}; yubiswitch') \
&& codesign --verify --deep --strict --verbose=2 "$result/Applications/yubiswitch.app" \
&& open "$result/Applications/yubiswitch.app"
warning: unknown setting 'eval-cores'
warning: unknown setting 'lazy-trees'
warning: Nix search path entry '/tmp/tmpehmc3b3d' does not exist, ignoring
--prepared:/nix/store/p7s16dfljhpx22gxf9d68smszg3l4g9r-yubiswitch-0.19/Applications/yubiswitch.app/Contents/Frameworks/ShortcutRecorder.framework/Versions/Current/.
--validated:/nix/store/p7s16dfljhpx22gxf9d68smszg3l4g9r-yubiswitch-0.19/Applications/yubiswitch.app/Contents/Frameworks/ShortcutRecorder.framework/Versions/Current/.
/nix/store/p7s16dfljhpx22gxf9d68smszg3l4g9r-yubiswitch-0.19/Applications/yubiswitch.app: valid on disk
/nix/store/p7s16dfljhpx22gxf9d68smszg3l4g9r-yubiswitch-0.19/Applications/yubiswitch.app: satisfies its Designated Requirement
```

```console
$ open "$(nix-build --no-out-link --expr 'with import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/refs/pull/592947/head.tar.gz") {}; yubiswitch')/Applications/yubiswitch.app"
# Runs successfully.
```

```console
$ codesign --verify --deep --strict --verbose=2 "$(nix-build --no-out-link --expr 'with import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/refs/pull/592947/head.tar.gz") {}; yubiswitch')/Applications/yubiswitch.app"
warning: unknown setting 'eval-cores'
warning: unknown setting 'lazy-trees'
warning: Nix search path entry '/tmp/tmpehmc3b3d' does not exist, ignoring
--prepared:/nix/store/p7s16dfljhpx22gxf9d68smszg3l4g9r-yubiswitch-0.19/Applications/yubiswitch.app/Contents/Frameworks/ShortcutRecorder.framework/Versions/Current/.
--validated:/nix/store/p7s16dfljhpx22gxf9d68smszg3l4g9r-yubiswitch-0.19/Applications/yubiswitch.app/Contents/Frameworks/ShortcutRecorder.framework/Versions/Current/.
/nix/store/p7s16dfljhpx22gxf9d68smszg3l4g9r-yubiswitch-0.19/Applications/yubiswitch.app: valid on disk
/nix/store/p7s16dfljhpx22gxf9d68smszg3l4g9r-yubiswitch-0.19/Applications/yubiswitch.app: satisfies its Designated Requirement
```

```console
$ "$(nix build --impure --no-link --print-out-paths --print-build-logs --refresh 'github:NixOS/nixpkgs?ref=pull/592947/head#yubiswitch')/Applications/yubiswitch.app/Contents/MacOS/yubiswitch" --version
warning: unknown setting 'eval-cores'
warning: unknown setting 'lazy-trees'
warning: Nix search path entry '/tmp/tmpehmc3b3d' does not exist, ignoring
2026-11-27 12:06:11.249 yubiswitch[35624:31980604] Helper information: {
    Label = "com.pallotron.yubiswitch.helper";
    LastExitStatus = 0;
    LimitLoadToSessionType = System;
    MachServices =     {
    };
    OnDemand = 1;
    PID = 27510;
    Program = "/Library/PrivilegedHelperTools/com.pallotron.yubiswitch.helper";
    ProgramArguments =     (
        "/Library/PrivilegedHelperTools/com.pallotron.yubiswitch.helper"
    );
}
2026-11-27 12:06:11.250 yubiswitch[35624:31980604] helper installedVersion: 5
2026-11-27 12:06:11.250 yubiswitch[35624:31980604] helper currentVersion: 5
```
