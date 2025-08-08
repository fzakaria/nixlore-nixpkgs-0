From: "soyouzpanda" <soyouzpanda@soyouzpanda.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/50] perlPackages.CassandraClient: init at 0.21
Date: Fri, 08 Aug 2025 17:23:54 +0000
Message-ID: <432054.patch.7b3cffb1e31e@nixpkgs.nixlore.dev>
In-Reply-To: <432054@nixpkgs.nixlore.dev>
References: <432054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432054/commits/7b3cffb1e31ee069fa9ddf7f5ca57917894141cb
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 38 ++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index d7530d84dac3..37c94b37bc66 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -3280,6 +3280,44 @@ with self;
     };
   };
 
+  CassandraClient = buildPerlPackage {
+    pname = "Cassandra-Client";
+    version = "0.21";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/T/TV/TVDW/Cassandra-Client-0.21.tar.gz";
+      hash = "sha256-csKllW4ezxCLZkb9XdSgM4CaBElkEzBXMz6qZ1+7vgQ=";
+    };
+    propagatedBuildInputs = [
+      AnyEvent
+      AnyEventXSPromises
+      Clone
+      DevelGlobalDestruction
+      EV
+      Encode
+      IO
+      IOSocketINET6
+      NetSSLeay
+      RefUtil
+      ScalarListUtils
+      SubCurrent
+    ];
+    checkInputs = [
+      AnyEvent
+      CompressLZ4
+      CompressSnappy
+      DevelCycle
+      TestException
+    ];
+    meta = {
+      description = "Perl library for accessing Cassandra using its binary network protocol";
+      homepage = "https://github.com/tvdw/perl-dbd-cassandra";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+    };
+  };
+
   CatalystActionRenderView = buildPerlPackage {
     pname = "Catalyst-Action-RenderView";
     version = "0.16";
