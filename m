From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] durdraw: remove redundant __structuredAttrs, use finalAttrs
Date: Thu, 08 Oct 2026 20:46:57 +0000
Message-ID: <571869.patch.718ecd8d6b28@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/718ecd8d6b2850fb467067a0589800dd0c689152
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/durdraw/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/du/durdraw/package.nix b/pkgs/by-name/du/durdraw/package.nix
index 8e6dc24fe239..443a797b6b91 100644
--- a/pkgs/by-name/du/durdraw/package.nix
+++ b/pkgs/by-name/du/durdraw/package.nix
@@ -9,16 +9,15 @@
   tzdata,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "durdraw";
   version = "0.30.1";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "durdraw";
     repo = "durdraw";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-kiSqjULJqpz4mGTXfvM0R4N/YNvnG8OPz83QJMqKSXQ=";
   };
 
@@ -66,10 +65,10 @@ python3Packages.buildPythonApplication rec {
       block characters, and PNG/GIF export via ansilove.
     '';
     homepage = "https://durdraw.org";
-    changelog = "https://github.com/durdraw/durdraw/releases/tag/${version}";
+    changelog = "https://github.com/durdraw/durdraw/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ tahuffman1s ];
     mainProgram = "durdraw";
     platforms = lib.platforms.unix;
   };
-}
+})
