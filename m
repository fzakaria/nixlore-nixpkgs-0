From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] limine: use compound licenses
Date: Sun, 24 May 2026 20:43:27 +0000
Message-ID: <523768.patch.802f1f37123e@nixpkgs.nixlore.dev>
In-Reply-To: <523768@nixpkgs.nixlore.dev>
References: <523768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523768/commits/802f1f37123ed7e7290539d3f821fa2768982be4
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/limine/package.nix | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
index 885c64f795f8..280fdf73278e 100644
--- a/pkgs/by-name/li/limine/package.nix
+++ b/pkgs/by-name/li/limine/package.nix
@@ -101,15 +101,19 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
     badPlatforms = lib.platforms.darwin;
     # Caution. Some submodules have different licenses.
-    license = with lib.licenses; [
-      asl20 # cc-runtime
-      bsd0 # freestanding-headers, freestanding-toolchain, limine-protocol, pdgzip
-      bsd2 # limine, flanterm, libfdt, PicoEFI
-      bsd2Patent # PicoEFI
-      bsd3 # PicoEFI
-      bsdAxisNoDisclaimerUnmodified # PicoEFI
-      mit # PicoEFI, stb_image
-    ];
+    license =
+      with lib.licenses;
+      AND [
+        asl20 # cc-runtime
+        bsd0 # freestanding-headers, freestanding-toolchain, limine-protocol, pdgzip
+        bsd2 # limine, flanterm, libfdt, PicoEFI
+        (OR [
+          bsd2Patent # PicoEFI
+          bsd3 # PicoEFI
+          bsdAxisNoDisclaimerUnmodified # PicoEFI
+        ])
+        mit # PicoEFI, stb_image
+      ];
     maintainers = with lib.maintainers; [
       johnrtitor
       lzcunt
