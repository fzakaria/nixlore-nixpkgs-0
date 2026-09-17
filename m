From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/40] python3Packages.hmmlearn: ignore numpy deprecation warnings
Date: Thu, 17 Sep 2026 21:42:28 +0000
Message-ID: <564353.patch.c2c600667060@nixpkgs.nixlore.dev>
In-Reply-To: <564353@nixpkgs.nixlore.dev>
References: <564353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564353/commits/c2c6006670602cc7cc46bd912888cff6cf8d5103
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hmmlearn/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/hmmlearn/default.nix b/pkgs/development/python-modules/hmmlearn/default.nix
index 2ab1afc02de0..657556bcfe0d 100644
--- a/pkgs/development/python-modules/hmmlearn/default.nix
+++ b/pkgs/development/python-modules/hmmlearn/default.nix
@@ -50,6 +50,8 @@ buildPythonPackage (finalAttrs: {
   pytestFlags = [
     "--pyargs"
     "hmmlearn"
+    # DeprecationWarning: Setting the shape on a NumPy array has been deprecated
+    "-Wignore::DeprecationWarning"
   ];
 
   meta = {
