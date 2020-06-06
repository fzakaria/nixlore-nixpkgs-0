From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Google Chrome complains that its SUID sandbox isn't configured correctly
Date: Sat, 06 Jun 2020 05:15:30 +0000
Message-ID: <89599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89599
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I installed Google Chrome from nixpkgs, but, when I tried to run it, it exits with the following messages:
```
[31563:31563:0606/041236.148772:FATAL:setuid_sandbox_host.cc(158)] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I'm aborting now. You need to make sure that /nix/store/pd6zf53b5150pk2qlvf15a7ddwxv2mgy-google-chrome-83.0.4103.61/share/google/chrome/chrome-sandbox is owned by root and has mode 4755.
[1]    31563 trace trap (core dumped)  .nix-profile/bin/google-chrome-stable
[0606/041236.670612:ERROR:nacl_helper_linux.cc(308)] NaCl helper process running without a sandbox!                                                                                                                 
Most likely you need to configure your SUID sandbox correctly
```
The above is the entirety of its output (other than the core-dump).  For the file `/nix/store/pd6zf53b5150pk2qlvf15a7ddwxv2mgy-google-chrome-83.0.4103.61/share/google/chrome/chrome-sandbox` about which it complains, `ls -l` gives the following output:
```
-r-xr-xr-x 2 root root 258856 Jan  1  1970 /nix/store/pd6zf53b5150pk2qlvf15a7ddwxv2mgy-google-chrome-83.0.4103.61/share/google/chrome/chrome-sandbox
```
I normally use Chromium, but I was trying Google Chrome per <https://github.com/NixOS/nixpkgs/issues/89512#issuecomment-639475840>.

For Chromium, I have a NixOS option `security.chromiumSuidSandbox.enable = true`.  Does Chrome need some equivalent of this?

**To Reproduce**
```sh
$ nix-env -iA nixos.google-chrome
$ ~/.nix-profile/bin/google-chrome-stable
```
**Notify maintainers**
@msteen

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.43-hardened, NixOS, 20.09pre228204.467ce5a9f45 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.5`
 - channels(root): `"nixos-20.09pre228204.467ce5a9f45"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [google-chrome]
# a list of nixos modules affected by the problem
module: []
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89599
