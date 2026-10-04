From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ledfx: 2.1.9 -> 2.2.1
Date: Sun, 04 Oct 2026 19:17:15 +0000
Message-ID: <570245.patch.2798e0dfadc4@nixpkgs.nixlore.dev>
In-Reply-To: <570245@nixpkgs.nixlore.dev>
References: <570245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570245/commits/2798e0dfadc4e31bfe9c7f8d48c50035de569e21
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/LedFx/LedFx/compare/v2.1.9...v2.2.1

Changelog: https://github.com/LedFx/LedFx/releases/tag/v2.2.1
---
 pkgs/by-name/le/ledfx/package.nix | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/le/ledfx/package.nix b/pkgs/by-name/le/ledfx/package.nix
index 1db62953bff2..7a8e337ac48a 100644
--- a/pkgs/by-name/le/ledfx/package.nix
+++ b/pkgs/by-name/le/ledfx/package.nix
@@ -6,23 +6,16 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "ledfx";
-  version = "2.1.9";
+  version = "2.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "LedFx";
     repo = "LedFx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-h3bevsvgRILzAnQKSJj8X5AixB8qsyhf2+SkolSEdbk=";
+    hash = "sha256-tLX1WTXshVe24v53EvME1Nw4ob52dNB1olLoeRK7HJs=";
   };
 
-  postPatch = ''
-    substituteInPlace tests/conftest.py \
-      --replace-fail '"uv",' "" \
-      --replace-fail '"run",' "" \
-      --replace-fail '"ledfx",' "\"$out/bin/ledfx\","
-  '';
-
   pythonRelaxDeps = true;
 
   pythonRemoveDeps = [
@@ -68,13 +61,14 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     uvloop
     stupidartnet
     python-dotenv
-    pyfastnoiselite
+    pyfastnoiselite-ledfx
     netifaces2
     packaging
     samplerate-ledfx
     audio-hotplug
     aiosendspin
     pyflac
+    dbus-fast
   ];
 
   optional-dependencies = {
@@ -101,5 +95,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ SuperSandro2000 ];
     mainProgram = "ledfx";
+    platforms = lib.platforms.linux;
   };
 })
