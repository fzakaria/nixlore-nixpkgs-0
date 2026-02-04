From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] smbclient-ng: migrate to finalAttrs
Date: Wed, 04 Feb 2026 14:02:46 +0000
Message-ID: <486927.patch.0ddf2f6330b2@nixpkgs.nixlore.dev>
In-Reply-To: <486927@nixpkgs.nixlore.dev>
References: <486927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486927/commits/0ddf2f6330b2b29a264f8192d2b11bcf72844210
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smbclient-ng/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sm/smbclient-ng/package.nix b/pkgs/by-name/sm/smbclient-ng/package.nix
index 6b527c52e956..43724f3c4a5d 100644
--- a/pkgs/by-name/sm/smbclient-ng/package.nix
+++ b/pkgs/by-name/sm/smbclient-ng/package.nix
@@ -4,7 +4,7 @@
   python3,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "smbclient-ng";
   version = "3.0.0";
   pyproject = true;
@@ -12,7 +12,7 @@ python3.pkgs.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "p0dalirius";
     repo = "smbclient-ng";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-W0f+PxPjI5raIjUNK7fcfPvFugrJxLZTWZPpX/6P56w=";
   };
 
@@ -39,9 +39,9 @@ python3.pkgs.buildPythonApplication rec {
   meta = {
     description = "Tool to interact with SMB shares";
     homepage = "https://github.com/p0dalirius/smbclient-ng";
-    changelog = "https://github.com/p0dalirius/smbclient-ng/releases/tag/${version}";
+    changelog = "https://github.com/p0dalirius/smbclient-ng/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "smbclientng";
   };
-}
+})
