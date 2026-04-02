From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: build-support/vm: enable structuredAttrs for runInLinuxVM broke VMtesting
Date: Thu, 02 Apr 2026 07:01:40 +0000
Message-ID: <505925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505925
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

https://github.com/NixOS/nixpkgs/pull/498273 broke VMtesting with debian images for me with

```                                                                                                                                                                                                                                                                                                                                                                         
unpacking Debs...                                                                                                                                                                                                                                                                                                                                                                                                                         
initialising Dpkg DB...                                                                                                                                                                                                                                                                                                                                                                                                                   
touch: cannot touch '/mnt/etc/shells': No such file or directory 
```

Reverting this by pinning https://github.com/NixOS/nixpkgs/commit/c1acd8a5db6c1fd4cb299999793431e6aad085c1 - the commit right before the changes from #498273 - fixes this issue.

Revert: https://github.com/NixOS/nixpkgs/pull/505929

### Steps to reproduce

```
{
  vmTools,
  runCommand,
  buildPackages,
}:

let
  debImage = buildPackages.vmTools.makeImageFromDebDist (
    vmTools.debDistros.debian13x86_64
    // {
      extraDebs = [
          # PROPRIETARY THINGS
        ];

      extraPackages = [ "init-system-helpers" ];
    }
  );

  overrides = {
    diskImage = debImage;
    diskImageFormat = "qcow2";

    memSize = 14 * 1024;
    enableParallelBuilding = true;
  };

  checkIfServicesRunning =
    let
      runCommandCfg = {
        nativeBuildInputs = [
          buildPackages.gawk
          buildPackages.gnused
          buildPackages.gnugrep
        ];
      };
    in
    runCommand "check-service-runs" runCommandCfg ''
      files=(
        # PROPRIETARY THINGS, List of files
      )

      echo "Checking binaries for nix pathes"
      for file in "''${files[@]}"; do
        if [ ! -e "$file" ]; then
          echo "FAILED TO FIND: $file";
          exit 1
        fi

        binary="$(cat "$file" | awk '/ExecStart.*/' | sed -E 's/^ExecStart=(.*)\ --config.*/\1/')"
        strings "$binary" | grep "/nix/store" | grep -q --invert-match "vendor-cargo" && {
          echo "Found /nix/ in ExecStart= from $file"
          exit 1
        }

        echo "No /nix/ in ExecStart binary from $file, cool!"
      done

      for file in "''${files[@]}"; do
        command="$(cat "$file" | awk '/ExecStart.*/' | sed -E 's/^ExecStart=(.*)/\1/; s/\brun\b/verify-config/')"
        eval "$command" || exit 1
        echo "SUCCES: '$command'"
      done

      echo "Done testing."
      touch $out
    '';

in
buildPackages.vmTools.runInLinuxImage (checkIfServicesRunning.overrideAttrs (p: p // overrides))
```

### Expected behaviour

It does not break.

### Screenshots

_No response_

### Relevant log output

```console
unpacking Debs...                                                                                                                                                                                                                                                                                                                                                                                                                         
initialising Dpkg DB...                                                                                                                                                                                                                                                                                                                                                                                                                   
touch: cannot touch '/mnt/etc/shells': No such file or directory  
```

From https://github.com/NixOS/nixpkgs/blame/87ed7ef6990a780e30068a2d052cc207506b3046/pkgs/build-support/vm/default.nix#L767

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`                                                                                                                                                                                                                                                                                                                                                                                                               
 - host os: `Linux 6.12.67, NixOS, 25.11 (Xantusia), 25.11.20260128.fa83fd8`                                                                                                                                                                                                                                                                                                                                                              
 - multi-user?: `yes`                                                                                                                                                                                                                                                                                                                                                                                                                     
 - sandbox: `yes`                                                                                                                                                                                                                                                                                                                                                                                                                         
 - version: `nix-env (Nix) 2.31.2`                                                                                                                                                                                                                                                                                                                                                                                                        
 - nixpkgs: `/var/src/nixpkgs`

### Notify maintainers

@SFrijters @philiptaron 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505925
