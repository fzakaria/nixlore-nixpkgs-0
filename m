From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/23] python3Packages.faiss: disable updateScript
Date: Wed, 18 Nov 2026 17:49:05 +0000
Message-ID: <590011.patch.fa563a34b02b@nixpkgs.nixlore.dev>
In-Reply-To: <590011@nixpkgs.nixlore.dev>
References: <590011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590011/commits/fa563a34b02bb57ee2faeeee3b98f204bc4eae4d
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version and src come from faiss-build, so the default nix-update script on this package fails and cannot update it. It is updated with faiss. No derivation changes.

Assisted-by: Claude Code
---
 pkgs/development/python-modules/faiss/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/faiss/default.nix b/pkgs/development/python-modules/faiss/default.nix
index 76bb135148f8..447b5eb5dce6 100644
--- a/pkgs/development/python-modules/faiss/default.nix
+++ b/pkgs/development/python-modules/faiss/default.nix
@@ -41,6 +41,9 @@ buildPythonPackage {
   passthru = {
     inherit (faiss-build) cudaSupport cudaPackages pythonSupport;
 
+    # The version and src come from faiss-build, nix-update on this package cannot update them
+    updateScript = null;
+
     tests = {
       pytest = callPackage ./pytest.nix { inherit faiss-build; };
     };
