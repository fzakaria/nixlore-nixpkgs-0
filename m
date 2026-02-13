From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: make the default ld interpreter path work like /usr/bin/env already does
Date: Fri, 13 Feb 2026 03:57:37 +0000
Message-ID: <490000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490000
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/usr/bin/env` has a handy symlink to the "current" "active" evironment:

```
andy@bark ~> ls -l /usr/bin/env
lrwxrwxrwx 1 root root 65 Feb  7 22:00 /usr/bin/env -> /nix/store/48nhpn1dv5pn74018agdz7qrbiik2sd5-coreutils-9.8/bin/env
```

Cool. How about let's do the same thing with the standard dynamic linker path?

```
andy@bark ~> readelf -p .interp $(which env)

String dump of section '.interp':
  [     0]  /nix/store/vr7ds8vwbl2fz7pr221d5y0f8n9a5wda-glibc-2.40-218/lib/ld-linux-x86-64.so.2
```

`/lib64/ld-linux-x86-64.so.2` (or equivalent standard path for other arches) should symlink to this file.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490000
