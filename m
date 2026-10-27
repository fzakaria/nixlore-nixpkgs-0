From: "hz2" <hz2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tt-system-tools: install hugepages-setup
Date: Tue, 27 Oct 2026 21:58:32 +0000
Message-ID: <579811.patch.a493880bcc94@nixpkgs.nixlore.dev>
In-Reply-To: <579811@nixpkgs.nixlore.dev>
References: <579811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579811/commits/a493880bcc9441ac8efb9c61e273a1ef04334733
X-GitHub-Login: hz2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install upstream's hugepage setup script as libexec/tt-system-tools/hugepages-setup,
wrapped with its runtime dependencies. Let the override file path be set through
TT_HUGEPAGES_OVERRIDE_FILE, and avoid a division by zero when an override is set
but no card is present.

Assisted-by: Claude Code (Claude Sonnet 5)
---
 pkgs/by-name/tt/tt-system-tools/package.nix | 28 +++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/pkgs/by-name/tt/tt-system-tools/package.nix b/pkgs/by-name/tt/tt-system-tools/package.nix
index 2a472fa8a1c0..da3a5215ce0f 100644
--- a/pkgs/by-name/tt/tt-system-tools/package.nix
+++ b/pkgs/by-name/tt/tt-system-tools/package.nix
@@ -5,6 +5,10 @@
   makeWrapper,
   tt-smi,
   pstree,
+  pciutils,
+  gawk,
+  coreutils,
+  nixosTests,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tt-system-tools";
@@ -24,6 +28,16 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   dontConfigure = true;
   dontBuild = true;
 
+  # make the override file selectable, and don't divide by zero when the
+  # override is set but no card is present
+  postPatch = ''
+    substituteInPlace hugepages-setup/hugepages-setup.sh \
+      --replace-fail 'file_path="/opt/tenstorrent/bin/hugepages-override.txt"' \
+        'file_path="''${TT_HUGEPAGES_OVERRIDE_FILE:-/opt/tenstorrent/bin/hugepages-override.txt}"' \
+      --replace-fail 'HP_COUNT=$((HP_OVERRIDE / TT_COUNT))' \
+        'HP_COUNT=$((TT_COUNT ? HP_OVERRIDE / TT_COUNT : 0))'
+  '';
+
   installPhase = ''
     runHook preInstall
 
@@ -36,9 +50,23 @@ stdenvNoCC.mkDerivation (finalAttrs: {
         ]
       }
 
+    install -Dm755 hugepages-setup/hugepages-setup.sh $out/libexec/tt-system-tools/hugepages-setup
+    wrapProgram "$out/libexec/tt-system-tools/hugepages-setup" \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          pciutils
+          gawk
+          coreutils
+        ]
+      }
+
     runHook postInstall
   '';
 
+  passthru.tests = {
+    inherit (nixosTests) tenstorrent;
+  };
+
   meta = {
     description = "System tools for Tenstorrent cards";
     homepage = "https://github.com/tenstorrent/tt-system-tools";
