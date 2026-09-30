From: "Priyanshu Tripathi" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apacheKafka: add toggle for cruise-control
Date: Wed, 30 Sep 2026 11:10:48 +0000
Message-ID: <568598.patch.b4bcfc13624f@nixpkgs.nixlore.dev>
In-Reply-To: <568598@nixpkgs.nixlore.dev>
References: <568598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568598/commits/b4bcfc13624f37f7178a977dd4d4639b4385161a
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/apache-kafka/generic.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/servers/apache-kafka/generic.nix b/pkgs/servers/apache-kafka/generic.nix
index 54ad47c9d4b6..34fe78cd2472 100644
--- a/pkgs/servers/apache-kafka/generic.nix
+++ b/pkgs/servers/apache-kafka/generic.nix
@@ -16,6 +16,9 @@
   gnused,
   ps,
   nixosTests,
+
+  cruise-control,
+  enableCruiseControl ? false,
 }:
 
 let
@@ -67,6 +70,9 @@ stdenv.mkDerivation rec {
         --prefix PATH : "${bash}/bin:${coreutils}/bin:${gnugrep}/bin:${gnused}/bin"
     done
     chmod +x $out/bin\/*
+  ''
+  + lib.optionalString enableCruiseControl ''
+    ln -s ${lib.getLib cruise-control}/share/java/*.jar $out/libs/
   '';
 
   passthru = {
