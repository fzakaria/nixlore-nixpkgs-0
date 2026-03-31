From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] all-packages: Drop unused cassandra python argument
Date: Tue, 31 Mar 2026 19:32:32 +0000
Message-ID: <505432.patch.966b542c68e7@nixpkgs.nixlore.dev>
In-Reply-To: <505432@nixpkgs.nixlore.dev>
References: <505432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505432/commits/966b542c68e7e0d5f28d2f5450ca953b792479ff
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and drop the ... so that this doesn't happen again.
---
 pkgs/servers/nosql/cassandra/generic.nix | 1 -
 pkgs/top-level/all-packages.nix          | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/servers/nosql/cassandra/generic.nix b/pkgs/servers/nosql/cassandra/generic.nix
index c540952e45b6..ba4d32e2750f 100644
--- a/pkgs/servers/nosql/cassandra/generic.nix
+++ b/pkgs/servers/nosql/cassandra/generic.nix
@@ -17,7 +17,6 @@
   sha256,
   extraMeta ? { },
   callPackage,
-  ...
 }:
 
 let
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cb5759dcc792..fa1a452e7985 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8078,7 +8078,6 @@ with pkgs;
     # Effective Cassandra 4.0.2 there is full Java 11 support
     #  -- https://cassandra.apache.org/doc/latest/cassandra/new/java11.html
     jre = pkgs.jdk11_headless;
-    python = python3;
   };
   cassandra = cassandra_4;
 
