From: "Julius Zeidler" <jz@chaos.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] js8call: 2.5.2 -> 3.0.3
Date: Sun, 26 Jul 2026 15:43:16 +0000
Message-ID: <545990.patch.a6b8301d28b6@nixpkgs.nixlore.dev>
In-Reply-To: <545990@nixpkgs.nixlore.dev>
References: <545990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545990/commits/a6b8301d28b6967d1d6a67af0308570ade7c1b4a
X-GitHub-Login: zeidlos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fixes the fetchFromGitHub tag: release/<version> is only a branch
upstream, not a git tag, so refs/tags resolution 404s against codeload
(this already affected 2.5.2, masked by the cached store path). Use the
real vX.Y.Z tag instead. The 3.x reorg also moved the .desktop file out
of the repo root into .github/workflows/misc/.
---
 pkgs/by-name/js/js8call/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/js/js8call/package.nix b/pkgs/by-name/js/js8call/package.nix
index 3b547b54b4e7..d7066c208bf4 100644
--- a/pkgs/by-name/js/js8call/package.nix
+++ b/pkgs/by-name/js/js8call/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "js8call";
-  version = "2.5.2";
+  version = "3.0.3";
 
   src = fetchFromGitHub {
     owner = "JS8Call-improved";
     repo = "JS8Call-improved";
-    tag = "release/${finalAttrs.version}";
-    hash = "sha256-dpPh3+s29ksdVGc1I5JOJrqzS51Bda8afgU5RrO6B3w=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yT+0nZQqNHQrc2biL2Qneg6CdNC2yy7bs+NvdQ3I1gQ=";
   };
 
   nativeBuildInputs = [
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp JS8Call $out/bin/js8call
     cp ../LICENSE ../README.md $out/share/doc/js8call
     cp ../artwork/js8call_icon.png $out/share/icons/hicolor/128x128/apps
-    cp ../JS8Call.desktop $out/share/applications
+    cp ../.github/workflows/misc/JS8Call.desktop $out/share/applications
     runHook postInstall
   '';
 
