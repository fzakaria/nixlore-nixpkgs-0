From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/system/service/systemd: bash here-document syntax causes inconsistent behavior
Date: Fri, 01 Aug 2025 14:16:04 +0000
Message-ID: <430135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430135
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When using the bash [here-document](https://www.gnu.org/software/bash/manual/bash.html#Here-Documents) syntax in a systemd unit, the ending delimiter is not always properly escaped, sometimes causing build failures, bugs, or other inconsistent behavior.

### Steps to reproduce

## Scenario One

Create a systemd service like so
``` nix 
  systemd.services = {
    "here-document-test" = {
      wantedBy = ["multi-user.target"];
      after = ["local-fs.target"];

      serviceConfig = {
        Type = "oneshot";
        User = "root";
        RemainAfterExit = true;

        ExecStart = pkgs.writeShellScript "here-document-test" ''
          set -e

          mkdir -p "/var/test"
          
          touch "/var/test/file.txt"
          
          cat << EOF > "/var/test/file.txt"
          This is some text
          EOF
        '';
      }; 
    };
  };
```
Rebuild the system.

When you `cat` the contents of the created file, it will read
```
          This is some text
          EOF
```
Change the last block to the following, so the ending delimiter is fully left-aligned. This is sometimes suggested as a solution to here-document bugs because it is white space sensitive. However, the actual execution, as seen below, breaks formatting conventions, and is incorrect bash syntax.
``` bash
          cat << EOF > "/var/test/file.txt"
          This is some text
EOF
```
Rebuild the system.

When you `cat` the contents of the file, it will read
``` 
          This is some text
```
## Scenario 2

Given this nix expression, which I wrote while working on `nixos/services/web-apps/drupal.nix`, building the service will fail because nix can't find the ending delimiter. This expression is not currently in use, and ultimately we had to choose another option because of the bug described here.
``` nix
    {
      # Run a service that prepares the state directory.
      systemd.services = mkMerge [
        (mapAttrs' (
          hostName: cfg:
          (nameValuePair "drupal-state-init-${hostName}" {
            wantedBy = [ "multi-user.target" ];
            before = [ "nginx.service" ];
            after = [ "local-fs.target" ];

            serviceConfig = {
              Type = "oneshot";
              User = "root";
              RemainAfterExit = true;

              ExecStart = writeShellScript "drupal-state-init-${hostName}" ''
                set -e

                if [ ! -d "${cfg.stateDir}/sites" ]; then
                  echo "Preparing sites directory..."
                  cp -r "${cfg.package}/share/php/drupal/sites" "${cfg.stateDir}"
                fi

                if [ ! -d "${cfg.filesDir}" ]; then
                  echo "Preparing files directory..."
                  mkdir -p "${cfg.filesDir}"
                  chown -R ${user}:${webserver.group} ${cfg.filesDir}
                fi

                settings_file="${cfg.stateDir}/sites/default/settings.php"
                default_settings="${cfg.package}/share/php/drupal/sites/default/default.settings.php"

                if [ ! -f "$settings_file" ]; then
                  echo "Preparing settings.php for ${hostName}..."
                  cp "$default_settings" "$settings_file"

                  # This block causes a build failure
                  cat <<EOF >> $settings_file
                  // This is a PHP comment
                  EOF

                  chmod 644 "$settings_file"
                fi

                # Link the NixOS-managed settings file to the state directory.
                ln -sf ${drupalSettings hostName cfg} ${cfg.stateDir}/sites/default/settings.nixos-${hostName}.php

                # Set or reset file permissions so that the web user and webserver owns them.
                chown -R ${user}:${webserver.group} ${cfg.stateDir}
              '';
            };

            # Rerun this service if certain settings were updated
            reloadTriggers = [
              cfg.extraConfig
              cfg.privateFilesDir
              cfg.configSyncDir
            ];
          })
        ) eachSite)

        (optionalAttrs (any (v: v.database.createLocally) (attrValues eachSite)) {
          httpd.after = [ "mysql.service" ];
        })
      ];
    }

```
However... if you fully left align the ending `EOF`, the build will succeed.

### Expected behaviour

Ending delimeters should work when aligned with the line that declares the starting delimeter, not when the ending delimeter is fully left aligned. The whitespace should be escaped or handled properly.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.39, NixOS, 25.11 (Xantusia), 25.11.20250723.fc02ee7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/jacqyqisdslxrz4f5jkkpddlqfp8az4z-nixpkgs/nixpkgs`
```
### Notify maintainers

@flokli
@arianvp
@elvishjerricco
@aanderse
 @grimmauld

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/430135
