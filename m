From: "Diax170" <Diax170@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: epsonscan2: can't scan over WiFi
Date: Wed, 01 Jul 2026 15:07:36 +0000
Message-ID: <537459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537459
X-GitHub-Login: Diax170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Can't use epsonscan2 to scan files over WiFi Direct

### Steps to reproduce

Install epsonscan2 and do:
```
epsonscan2 -c
epsonscan2 -s <printer ip> DefaultSettings.SF2
```
### Expected behaviour

The file gets properly scanned and saved

### Screenshots

https://github.com/user-attachments/assets/2073ee7c-5f32-412e-b7be-c405c99ccbbd

### Relevant log output
```console
ERROR : Unable to send data. Check the connection to the scanner and try again.
```
### Additional context

My printer is Epson EcoTank L3270

Appears to be a library linking/packaging issue

Most relevant last 307 lines of strace + a /tmp/test.txt file epsonscan generated: https://gist.github.com/Diax170/ddbe1f7777139a7d9b0fa64ec027b6f8 (original trace had ~5MB so I couldn't upload it)

Relevant section:
```
95290 connect(3, {sa_family=AF_INET, sin_port=htons(1865), sin_addr=inet_addr("10.203.214.118")}, 16) = 0
95290 read(3 <unfinished ...>
95291 <... semtimedop resumed>)         = -1 EAGAIN (Resource temporarily unavailable)
95291 semtimedop(13, [{sem_num=0, sem_op=0, sem_flg=SEM_UNDO}, {sem_num=0, sem_op=1, sem_flg=SEM_UNDO}], 2, {tv_sec=1, tv_nsec=0}) = -1 EAGAIN (Resource temporarily unavailable)
95291 semtimedop(13, [{sem_num=0, sem_op=0, sem_flg=SEM_UNDO}, {sem_num=0, sem_op=1, sem_flg=SEM_UNDO}], 2, {tv_sec=1, tv_nsec=0} <unfinished ...>
95290 <... read resumed>, "", 12)       = 0
95290 openat(AT_FDCWD, "/tmp/test.txt", O_WRONLY|O_CREAT|O_APPEND, 0666) = 6
95290 lseek(6, 0, SEEK_END)             = 1636
95290 fstat(6, {st_mode=S_IFREG|0644, st_size=1636, ...}) = 0
95290 write(6, "PopPacket recv err = 201\n", 25) = 25
95290 close(6)                          = 0
```
Update: I also put a `epson2-grep.log` file in the gist which is the original log with the following grep pattern applied: `\.so.*ENOENT`

Update: `epson-libs.log` contains stderr of `LD_DEBUG=libs epsonscan2 -s 10.203.214.118 DefaultSettings.SF2`

Tried:
- running both cli and gui
- enabling Avahi
- disabling firewall
- running epsonscan2 as root
- enabling non-free plugins `pkgs.epsonscan2.override { withNonFreePlugins = true; }`

Only running in FHS environment via `steam-run` succeeded

NixOS configuration: https://codeberg.org/OliMoli/nix-dots

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.1, NixOS, 26.11 (Zokor), 26.11.20260626.e73de5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/wgvvbx14rkkisi3r2zbgfh50c263wii4-source`

### Notify maintainers

@james-atkins

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/537459
