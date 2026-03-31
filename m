From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cassandra: use python3Packages
Date: Tue, 31 Mar 2026 19:32:31 +0000
Message-ID: <505432.patch.4e5d84a1c8df@nixpkgs.nixlore.dev>
In-Reply-To: <505432@nixpkgs.nixlore.dev>
References: <505432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505432/commits/4e5d84a1c8df6d0a3814abb54e697dd63ac8082b
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/cassandra/generic.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/nosql/cassandra/generic.nix b/pkgs/servers/nosql/cassandra/generic.nix
index df6c9eb3e08a..c540952e45b6 100644
--- a/pkgs/servers/nosql/cassandra/generic.nix
+++ b/pkgs/servers/nosql/cassandra/generic.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  python311Packages,
+  python3Packages,
   makeWrapper,
   gawk,
   bash,
@@ -41,11 +41,11 @@ stdenv.mkDerivation rec {
     url = "mirror://apache/cassandra/${version}/apache-cassandra-${version}-bin.tar.gz";
   };
 
-  pythonPath = with python311Packages; [ cassandra-driver ];
+  pythonPath = with python3Packages; [ cassandra-driver ];
 
-  nativeBuildInputs = [ python311Packages.wrapPython ];
+  nativeBuildInputs = [ python3Packages.wrapPython ];
 
-  buildInputs = [ python311Packages.python ] ++ pythonPath;
+  buildInputs = [ python3Packages.python ] ++ pythonPath;
 
   installPhase = ''
     runHook preInstall
