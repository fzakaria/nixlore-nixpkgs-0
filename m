From: "phibkro" <71797726+phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sambamba: fix x86_64-darwin build (drop -flto=full LDFLAG)
Date: Fri, 05 Jun 2026 10:12:40 +0000
Message-ID: <528329.patch.1cfd27ab8b71@nixpkgs.nixlore.dev>
In-Reply-To: <528329@nixpkgs.nixlore.dev>
References: <528329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528329/commits/1cfd27ab8b7118faf57824ffd6e875ec391c524e
X-GitHub-Login: phibkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Hydra failure on x86_64-darwin bails at link time:

    ld: unknown option: -flto=full
    clang: error: linker command failed with exit code 1

The Makefile sets `LDFLAGS = -L=-flto=full`, which ldc2 forwards as
`-flto=full` to whatever cc it invokes as the linker. GCC and LLVM
lld accept that flag (enables link-time optimization); Apple's `ld`
does not — `-flto=full` isn't part of its option set, so the link
fails before any LTO actually happens.

The cleanest non-invasive fix is to drop LTO on darwin. Cost: slightly
larger binary, no IPO at link time. Aarch64-darwin is already
excluded via `meta.platforms = x86_64`, so this only affects
x86_64-darwin.

Verified on macOS 15.6.1 Sequoia, Intel Mac: nix-build -A sambamba
lands /nix/store/.../sambamba-1.0.1 cleanly. Linux derivation hash
unchanged (postPatch is darwin-only; cache hit).

Assisted-by: Claude Opus 4.7 <noreply@anthropic.com>
---
 pkgs/by-name/sa/sambamba/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/sa/sambamba/package.nix b/pkgs/by-name/sa/sambamba/package.nix
index 3aa9d9cfc6b0..7aa37dbfe501 100644
--- a/pkgs/by-name/sa/sambamba/package.nix
+++ b/pkgs/by-name/sa/sambamba/package.nix
@@ -44,6 +44,18 @@ stdenv.mkDerivation (finalAttrs: {
     "CC=${stdenv.cc.targetPrefix}cc"
   ];
 
+  # The Makefile sets `LDFLAGS = -L=-flto=full`, which ldc2 forwards as
+  # `-flto=full` to whatever cc it invokes as the linker. GCC and LLVM
+  # lld accept this; Apple's `ld` does not ("ld: unknown option:
+  # -flto=full") and the link fails. Drop LTO on darwin — slightly
+  # larger binary, but builds. The aarch64-darwin path is already
+  # excluded via meta.platforms = x86_64; this only affects
+  # x86_64-darwin.
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace Makefile \
+      --replace-fail 'LDFLAGS     = -L=-flto=full' 'LDFLAGS     ='
+  '';
+
   # Upstream's install target is broken; copy manually
   installPhase = ''
     runHook preInstall
