From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] openssl: fall back to the default profile CA bundle on Linux; prefer /etc bundle on Darwin
Date: Sun, 04 Oct 2026 20:06:34 +0000
Message-ID: <570263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570263
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prefer the system bundle on Linux and Darwin. Fall back to the default
Nix profile only when it is absent, preserving explicit overrides and
failures for unusable system bundles.

This lets Git find the nix-darwin bundle when sudo clears
NIX_SSL_CERT_FILE. Add Linux VM coverage for bundle selection and
override precedence.

This should render hacks like https://github.com/nix-darwin/nix-darwin/pull/1868
unnecessary.

---

Demonstration of the problem:
```
>  sudo env GIT_TRACE_CURL=1 GIT_TRACE_CURL_NO_DATA=1 \
    git ls-remote https://github.com/NixOS/nixpkgs.git HEAD 2>&1 \
    | rg 'fallback'
17:51:04.763894 http.c:912              == Info:   OpenSSL default paths (fallback)
```
```c
>  cat ca-path.c
#include <stdio.h>
#include <openssl/x509.h>

int main(void)
{
    puts(X509_get_default_cert_file());
    return 0;
}
```
```
>  ./ca-path
/nix/var/nix/profiles/default/etc/ssl/certs/ca-bundle.crt
```
And the profile is 1 years+ old: it was initialized when I installed Lix on this machine and since it's not managed, it retains an old bundle.
```
>  /bin/ls -ldT /nix/var/nix/profiles/default
lrwxr-xr-x  1 root  wheel  43 Jul  2 18:07:07 2025 /nix/var/nix/profiles/default -> /nix/var/nix/profiles/per-user/root/profile
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/570263
base-commit: cd7f743c82ada75706f212b0f2a8f1c6a68786d8
