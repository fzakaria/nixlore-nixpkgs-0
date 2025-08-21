From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.cypari: less hostile checkPhase
Date: Thu, 21 Aug 2025 00:51:06 +0000
Message-ID: <435440.patch.4c2b94b7dee9@nixpkgs.nixlore.dev>
In-Reply-To: <435440@nixpkgs.nixlore.dev>
References: <435440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435440/commits/4c2b94b7dee9106d42a7731d8dedb06d4241d187
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cypari/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cypari/default.nix b/pkgs/development/python-modules/cypari/default.nix
index 7e96fde37fe6..0e0b528ccad0 100644
--- a/pkgs/development/python-modules/cypari/default.nix
+++ b/pkgs/development/python-modules/cypari/default.nix
@@ -47,8 +47,7 @@ buildPythonPackage rec {
 
   checkPhase = ''
     runHook preCheck
-    rm -r cypari
-    ${python.interpreter} -m cypari.test
+    ${python.interpreter} -P -m cypari.test
     runHook postCheck
   '';
 
