From: "Christoph Jabs" <contact@christophjabs.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] programmer-calculator: 3.0 -> 3.0-unstable-2025-11-06
Date: Tue, 30 Dec 2025 11:13:22 +0000
Message-ID: <475278.patch.e2de0ecbfff1@nixpkgs.nixlore.dev>
In-Reply-To: <475278@nixpkgs.nixlore.dev>
References: <475278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475278/commits/e2de0ecbfff113a50085aace49aa3bd5ba8595b8
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/programmer-calculator/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pr/programmer-calculator/package.nix b/pkgs/by-name/pr/programmer-calculator/package.nix
index 16a32ce8057e..aa973bdf5472 100644
--- a/pkgs/by-name/pr/programmer-calculator/package.nix
+++ b/pkgs/by-name/pr/programmer-calculator/package.nix
@@ -7,20 +7,20 @@
 
 gccStdenv.mkDerivation rec {
   pname = "programmer-calculator";
-  version = "3.0";
+  version = "3.0-unstable-2025-11-06";
 
   src = fetchFromGitHub {
     owner = "alt-romes";
     repo = "programmer-calculator";
-    rev = "v${version}";
-    sha256 = "sha256-9mv8Jac6j3fKWLLCu1Bd/T5dbegUB8rRgsj9MaQhFDw=";
+    rev = "153272c50b2491ddf25dfbfcf228a08a3b3ace69";
+    sha256 = "sha256-24OYG3tVxcc/1i9HRrzW/jPY41KnKkugLziWnG1wQIw=";
   };
 
   buildInputs = [ ncurses ];
 
   installPhase = ''
     runHook preInstall
-    install -Dm 555 pcalc -t "$out/bin"
+    install -Dm 555 bin/pcalc -t "$out/bin"
     runHook postInstall
   '';
 
@@ -32,7 +32,7 @@ gccStdenv.mkDerivation rec {
       representations, sizes, and overall close to the bits
     '';
     homepage = "https://alt-romes.github.io/programmer-calculator";
-    changelog = "https://github.com/alt-romes/programmer-calculator/releases/tag/v${version}";
+    changelog = "https://github.com/alt-romes/programmer-calculator/releases/tag/v${lib.versions.majorMinor version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ cjab ];
     platforms = lib.platforms.all;
