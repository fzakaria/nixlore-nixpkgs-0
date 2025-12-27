From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb*: mark vulnerable to 25.05
Date: Sat, 27 Dec 2025 09:50:33 +0000
Message-ID: <474530.patch.50ae072874da@nixpkgs.nixlore.dev>
In-Reply-To: <474530@nixpkgs.nixlore.dev>
References: <474530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474530/commits/50ae072874da06034405ae995046e53c3b6d927e
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: Requires additional work to be backported, 25.05 is soon to be EOL
---
 pkgs/by-name/mo/mongodb-ce/package.nix | 1 +
 pkgs/servers/nosql/mongodb/mongodb.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/by-name/mo/mongodb-ce/package.nix b/pkgs/by-name/mo/mongodb-ce/package.nix
index a13971b6b4a4..726e36510208 100644
--- a/pkgs/by-name/mo/mongodb-ce/package.nix
+++ b/pkgs/by-name/mo/mongodb-ce/package.nix
@@ -129,5 +129,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ drupol ];
     platforms = lib.attrNames (srcs version);
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    knownVulnerabilities = [ "CVE-2025-14847, public exploit available" ];
   };
 })
diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
index b847dfc278df..3094f0daa7bd 100644
--- a/pkgs/servers/nosql/mongodb/mongodb.nix
+++ b/pkgs/servers/nosql/mongodb/mongodb.nix
@@ -189,5 +189,6 @@ stdenv.mkDerivation rec {
       offline
     ];
     platforms = subtractLists systems.doubles.i686 systems.doubles.unix;
+    knownVulnerabilities = [ "CVE-2025-14847, public exploit available" ];
   };
 }
