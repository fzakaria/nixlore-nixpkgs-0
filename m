From: "phibkro" <71797726+phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dasm: fix x86_64-darwin build (bump min macOS target 10.5 -> 10.6)
Date: Fri, 05 Jun 2026 10:09:09 +0000
Message-ID: <528325.patch.a8422e451f6f@nixpkgs.nixlore.dev>
In-Reply-To: <528325@nixpkgs.nixlore.dev>
References: <528325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528325/commits/a8422e451f6f5afbf40f2a1cc831cca7041c422b
X-GitHub-Login: phibkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Hydra failure on x86_64-darwin (build N) bails at link time with

    ld: library not found for -lgcc_s.1

dasm's `src/Makefile` hardcodes `CFLAGS = -mmacosx-version-min=10.5`
on Darwin. For deployment target < 10.6, clang's link spec links
`libgcc_s.1.dylib` as the C++ unwinder; macOS 10.6+ uses libSystem
instead, which is what nixpkgs's apple-sdk provides. The 10.5
target therefore wants a library that isn't (and can't be) in the
sandbox.

Bump the hardcoded min target to 10.6. 10.6 shipped 2009, so the
practical compatibility surface is unchanged.

Verified on macOS 15.6.1 Sequoia, Intel Mac: nix-build -A dasm
builds + runs upstream's test suite + lands in the store. Linux
unaffected (postPatch is darwin-only; cache hit).

Assisted-by: Claude Opus 4.7 <noreply@anthropic.com>
---
 pkgs/by-name/da/dasm/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/da/dasm/package.nix b/pkgs/by-name/da/dasm/package.nix
index 064564e7b4ec..de9271bafb9b 100644
--- a/pkgs/by-name/da/dasm/package.nix
+++ b/pkgs/by-name/da/dasm/package.nix
@@ -25,6 +25,17 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  # src/Makefile hardcodes `CFLAGS = -mmacosx-version-min=10.5` on Darwin.
+  # For deployment target < 10.6, clang's link spec wants `libgcc_s.1.dylib`
+  # as the C++ unwinder; that lib isn't present in nixpkgs's apple-sdk
+  # (modern macOS uses libSystem's unwinder, picked up automatically for
+  # target >= 10.6). Bump to 10.6 — still about as backwards-compatible as
+  # 10.5 in practice (10.6 shipped 2009) but avoids the missing libgcc_s.1.
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace src/Makefile \
+      --replace-fail '-mmacosx-version-min=10.5' '-mmacosx-version-min=10.6'
+  '';
+
   configurePhase = false;
   installPhase = ''
     mkdir -p $out/bin
