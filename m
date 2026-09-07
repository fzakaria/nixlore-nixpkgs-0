From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] electron: allow use of suid sandbox
Date: Mon, 07 Sep 2026 16:41:42 +0000
Message-ID: <560945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560945
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

follows https://github.com/NixOS/nixpkgs/blob/ee9f3748e4a58da598d4cbdf599677bedeb83856/pkgs/applications/networking/browsers/chromium/default.nix#L147-L152

On non-NixOS linux:
```
bash-5.3$ nix build .#element-desktop
bash-5.3$ ./result/bin/element-desktop
[1018503:0907/183808.106421:FATAL:sandbox/linux/suid/client/setuid_sandbox_host.cc:166] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I'm aborting now. You need to make sure that /nix/store/ybjj4sa6isrx56mx0scjrghhb5n59v55-electron-42.9.3/libexec/electron/chrome-sandbox is owned by root and has mode 4755.
Trace/breakpoint trap      (core dumped) ./result/bin/element-desktop
bash-5.3$ nix eval .#element-desktop.electron.sandboxExecutableName
"__electron_42-suid-sandbox"
bash-5.3$ sudo cp /nix/store/ybjj4sa6isrx56mx0scjrghhb5n59v55-electron-42.9.3/libexec/electron/chrome-sandbox /run/wrappers/bin/__electron_42-suid-sandbox
bash-5.3$ sudo chmod 0000 /run/wrappers/bin/__electron_42-suid-sandbox
bash-5.3$ sudo chmod u+s,g-s,u+rx,g+x,o+x /run/wrappers/bin/__electron_42-suid-sandbox
bash-5.3$ ./result/bin/element-desktop
```
And now it works, so we can add this in system-manager, eg:
```nix
  security.wrappers =
    lib.genAttrs'
      (lib.unique [
        pkgs.element-desktop.electron
        pkgs.rstudio.electron
      ])
      (
        electron:
        lib.nameValuePair electron.sandboxExecutableName {
          owner = "root";
          group = "root";
          setuid = true;
          source = "${electron}/libexec/electron/chrome-sandbox";
        }
      );
```
ref. #89599
ref. #97682

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/560945
base-commit: 474f7d8c0be875a1faa1c01a185b1ccc18eaf499
