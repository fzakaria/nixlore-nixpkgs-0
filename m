From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pointcloud: fix build with postgresql 19
Date: Fri, 30 Oct 2026 16:42:35 +0000
Message-ID: <581048.patch.c609b5f8a142@nixpkgs.nixlore.dev>
In-Reply-To: <581048@nixpkgs.nixlore.dev>
References: <581048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581048/commits/c609b5f8a14221c6932be880af6dc9476e67df54
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pointcloud/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/ext/pointcloud/package.nix b/pkgs/servers/sql/postgresql/ext/pointcloud/package.nix
index 021f4041b4dd..46d3c5545c5e 100644
--- a/pkgs/servers/sql/postgresql/ext/pointcloud/package.nix
+++ b/pkgs/servers/sql/postgresql/ext/pointcloud/package.nix
@@ -34,6 +34,14 @@ postgresqlBuildExtension (finalAttrs: {
     hash = "sha256-uFbScxq21kt0jOjjyfMeO3i+bG2/kWS/Rrt3ZpOqEns=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "pgpointcloud_fix_build_with_pg19";
+      url = "https://github.com/pgpointcloud/pointcloud/commit/bf8302be04e2a98e830c7863ac010c21b62ee35c.patch";
+      hash = "sha256-Fh2uc8kT/P7Z0OZS3B0maVheAFFQbLL7JDfU2rlVgYQ=";
+    })
+  ];
+
   nativeBuildInputs = [
     autoconf
     automake
