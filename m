From: "BeatLink" <BeatLink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pihole-ftl (GCC 16, -Werror=unused-but-set-variable)
Date: Thu, 01 Oct 2026 05:52:39 +0000
Message-ID: <568900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/568900
X-GitHub-Login: BeatLink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

nixos-unstable (26.11), rev `b4fd65b198c599cbe814fcb9f42d25d021595ec9` (still failing at `c59305b`)

### Can Hydra reproduce this build failure?

Yes: https://hydra.nixos.org/build/347383023

### Steps to reproduce

```
nix build nixpkgs#pihole-ftl
```

on `x86_64-linux`.

### Relevant log output

```console
[ 76%] Building C object src/config/CMakeFiles/config.dir/validator.c.o
/build/source/src/config/validator.c: In function 'sanitize_dns_hosts':
/build/source/src/config/validator.c:824:13: error: variable 'i' set but not used [-Werror=unused-but-set-variable]
cc1: all warnings being treated as errors
make[2]: *** [src/config/CMakeFiles/config.dir/build.make:247: src/config/CMakeFiles/config.dir/validator.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1098: src/config/CMakeFiles/config.dir/all] Error 2
make: *** [Makefile:136: all] Error 2
```

### Cause

pihole-ftl builds with `-Werror`, and GCC 16 (16.2.0 here) now diagnoses `i` in `sanitize_dns_hosts`: it is declared and incremented, but never read. It is vestigial from the loop's O(n²) → O(n) rewrite described in the comment directly above it.

https://github.com/pi-hole/FTL/blob/v6.7.1/src/config/validator.c#L824

```c
int i = 0;
for(cJSON *item = val->json != NULL ? val->json->child : NULL; item != NULL; item = item->next, i++)
```

### Workaround

```nix
pihole-ftl = prev.pihole-ftl.overrideAttrs (old: {
  env = (old.env or { }) // {
    NIX_CFLAGS_COMPILE = "${old.env.NIX_CFLAGS_COMPILE or ""} -Wno-error=unused-but-set-variable";
  };
});
```

### Proper fix

Upstream dropping `int i = 0;` and the `, i++` would resolve it; a patch in nixpkgs would do in the meantime.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/568900
