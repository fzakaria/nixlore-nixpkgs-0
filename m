From: "ieNcos" <ieNcos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wechat-uos: can't download xxx.deb from any mirror
Date: Thu, 18 Sep 2025 02:08:06 +0000
Message-ID: <443932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443932
X-GitHub-Login: ieNcos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After running
`$ sudo nix flake update`
switching to the latest unstable version, I can't rebuild the system since nix can't download a .deb doc from any mirror.
Perhaps wechat has change the position of the file?

(I have https://cache.nixos.org in my substituters.)

### Steps to reproduce

1.
switch to the latest unstable version

2.
put `wechat-uos` in configeration file of the system

3. rebuild the system

### Expected behaviour

the package is generated correctly

### Screenshots

https://github.com/user-attachments/assets/95e0a27f-89bc-459f-aa66-f7eaa69920cd

### Relevant log output
```console
-> sudo nixos-rebuild switch --flake /etc/nixos#xxx
building the system configuration...
error: builder for '/nix/store/lsbbrz9h81hj0yjhn13ipgffc5h51acl-com.tencent.wechat_4.0.1.12_amd64.deb.drv' failed with exit code 1;
       last 21 log lines:
       >
       > trying https://pro-store-packages.uniontech.com/appstore/pool/appstore/c/com.tencent.wechat/com.tencent.wechat_4.0.1.12_amd64.deb
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       > 100    81  100    81    0     0    206      0 --:--:-- --:--:-- --:--:--   206
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 403
       > Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
       > 100    81  100    81    0     0    750      0 --:--:-- --:--:-- --:--:--   757
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 403
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       > 100    81  100    81    0     0    576      0 --:--:-- --:--:-- --:--:--   578
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 403
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       > 100    81  100    81    0     0    418      0 --:--:-- --:--:-- --:--:--   419
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 403
       > error: cannot download com.tencent.wechat_4.0.1.12_amd64.deb from any mirror
       For full logs, run:
         nix log /nix/store/lsbbrz9h81hj0yjhn13ipgffc5h51acl-com.tencent.wechat_4.0.1.12_amd64.deb.drv
error: 1 dependencies of derivation '/nix/store/f3zwryfbf1h846646bn4ppiz92xzynhb-wechat-uos-4.0.1.12.drv' failed to build
error: 1 dependencies of derivation '/nix/store/58gy9fi3yrslfgh64w92cqh476a8wnxc-wechat-uos-4.0.1.12.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vyba8zlnq5ima7gax8c695c1al45iyim-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xpmsgldm0n1z1vymj3qfii7qdq15064s-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/isq5hb2f7pka6zj9qx99l3cx50lyg5wq-wechat-uos-4.0.1.12_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wpxfrh9ab3q4ss74bczd2fnqm95s6sib-nixos-system-lavaSky-25.11.20250913.c23193b.drv' failed to build
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."lavaSky".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.12, NixOS, 25.05 (Warbler), 25.05.20250208.a79cfe0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/j33wzkzndh41cyyy7i18bqm1srlv84cq-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/443932
