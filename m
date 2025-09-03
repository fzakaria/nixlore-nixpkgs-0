From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rcu: Disable auto-added updateScript from python ecosystem
Date: Wed, 03 Sep 2025 06:10:12 +0000
Message-ID: <439768.patch.0c307041f90c@nixpkgs.nixlore.dev>
In-Reply-To: <439768@nixpkgs.nixlore.dev>
References: <439768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439768/commits/0c307041f90ccb4b908d253cf1bc7796c8483be2
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has no chance of ever succeeding, just stops my update.nix runs from succeeding.
---
 pkgs/by-name/rc/rcu/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/rc/rcu/package.nix b/pkgs/by-name/rc/rcu/package.nix
index e9c9d63dedf7..e07b3c89ef38 100644
--- a/pkgs/by-name/rc/rcu/package.nix
+++ b/pkgs/by-name/rc/rcu/package.nix
@@ -182,6 +182,9 @@ python3Packages.buildPythonApplication rec {
           lib.strings.substring versionSuffixPos 1 rcu.version
         })";
     };
+
+    # Python stuff automatically adds an updateScript that just fails
+    updateScript = null;
   };
 
   meta = {
