From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] npingler: install man pages
Date: Mon, 29 Sep 2025 23:39:44 +0000
Message-ID: <447345.patch.60f54c3fac2a@nixpkgs.nixlore.dev>
In-Reply-To: <447345@nixpkgs.nixlore.dev>
References: <447345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447345/commits/60f54c3fac2abd7ecf673f863cd636d8bf7dd9c7
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npingler/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/np/npingler/package.nix b/pkgs/by-name/np/npingler/package.nix
index 9953fbc3f18a..7ba718f3535f 100644
--- a/pkgs/by-name/np/npingler/package.nix
+++ b/pkgs/by-name/np/npingler/package.nix
@@ -25,12 +25,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-Fs5LPy9dX2hRyMo/YASQesXQoklqYDV78eXnlecet0E=";
 
+  buildFeatures = [ "clap_mangen" ];
 
   nativeBuildInputs = [
     installShellFiles
   ];
 
   postInstall = lib.optionalString emulatorAvailable ''
+    manpages=$(mktemp -d)
+    ${emulator} $out/bin/npingler util generate-man-pages "$manpages"
+    for manpage in "$manpages"/*; do
+      installManPage "$manpage"
+    done
+
     installShellCompletion --cmd npingler \
       --bash <(${emulator} $out/bin/npingler util generate-completions bash) \
       --fish <(${emulator} $out/bin/npingler util generate-completions fish) \
