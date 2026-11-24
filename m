From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lldpd
Date: Tue, 24 Nov 2026 12:19:15 +0000
Message-ID: <592148.c7131273351@nixpkgs.nixlore.dev>
In-Reply-To: <592148@nixpkgs.nixlore.dev>
References: <592148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/592148#issuecomment-7131273351
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following overlay pulling in https://github.com/lldpd/lldpd/pull/805 fixes the build:
```nix
final: prev: {
  lldpd = prev.lldpd.overrideAttrs ({ patches ? [], ... }: {
    patches = patches ++ [
      (final.fetchurl {
        name = "aarch64-u128.diff";
        url = "https://github.com/lldpd/lldpd/pull/805.diff?full_index=1";
        hash = "sha256-UoH+cxE8wydXpygi7mdS7WA8GhomeZAtBSP/9B2O0C8=";
      })
    ];
  });
}
```
By extension, bumping to *1.0.23* should also fix the build.

side note about the vendored code
While theoretically possible, removing the vendored code alltogether shows a missing include in the *lldpd* codebase.
Setting `postPatch = "rm -rf include/linux";` would require this patch:
```patch
diff --git a/src/daemon/interfaces-linux.c b/src/daemon/interfaces-linux.c
index 6f744ab..8fcd81b 100644
--- a/src/daemon/interfaces-linux.c
+++ b/src/daemon/interfaces-linux.c
@@ -21,6 +21,7 @@
 #include <unistd.h>
 #include <inttypes.h>
 #include <errno.h>
+#include <limits.h>
 #include <sys/ioctl.h>
 #if defined(__clang__)
 #  pragma clang diagnostic push
```
*Edit*: this makes the code compile properly. An earlier typo made me say that it wouldn't, but it does.
