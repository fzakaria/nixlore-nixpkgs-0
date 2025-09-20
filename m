From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rcu: Disable auto-added updateScript from python ecosystem
Date: Sat, 20 Sep 2025 15:01:02 +0000
Message-ID: <444667.patch.aebb7b58ac04@nixpkgs.nixlore.dev>
In-Reply-To: <444667@nixpkgs.nixlore.dev>
References: <444667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444667/commits/aebb7b58ac04240f4cbaaf5f046427445da396a1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has no chance of ever succeeding, just stops my update.nix runs from succeeding.

(cherry picked from commit 0c307041f90ccb4b908d253cf1bc7796c8483be2)
---
 pkgs/by-name/rc/rcu/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/rc/rcu/package.nix b/pkgs/by-name/rc/rcu/package.nix
index ecf14690f863..a204aa3e044d 100644
--- a/pkgs/by-name/rc/rcu/package.nix
+++ b/pkgs/by-name/rc/rcu/package.nix
@@ -179,6 +179,9 @@ python3Packages.buildPythonApplication rec {
           lib.strings.substring versionSuffixPos 1 rcu.version
         })";
     };
+
+    # Python stuff automatically adds an updateScript that just fails
+    updateScript = null;
   };
 
   meta = {
