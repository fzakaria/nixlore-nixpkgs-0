From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustfs: add big-parallel to requiredSystemFeatures
Date: Fri, 20 Nov 2026 21:56:49 +0000
Message-ID: <591025.patch.a1468d64be86@nixpkgs.nixlore.dev>
In-Reply-To: <591025@nixpkgs.nixlore.dev>
References: <591025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591025/commits/a1468d64be86f3e925e64ea2c9c280c407d2cf4c
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustfs/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ru/rustfs/package.nix b/pkgs/by-name/ru/rustfs/package.nix
index 65b2c750df95..14fce238ffbc 100644
--- a/pkgs/by-name/ru/rustfs/package.nix
+++ b/pkgs/by-name/ru/rustfs/package.nix
@@ -110,6 +110,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     });
   };
 
+  # can take over 5 hours on 2 cores and can consume significant RAM
+  requiredSystemFeatures = [ "big-parallel" ];
+
   meta = {
     description = "S3-compatible high-performance object storage system supporting migration and coexistence with other S3-compatible platforms such as MinIO and Ceph";
     homepage = "https://github.com/rustfs/rustfs";
