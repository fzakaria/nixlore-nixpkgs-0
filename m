From: "bitbloxhub" <45184892+bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pg-schema-diff: only build the pg-schema-diff binary
Date: Wed, 14 Jan 2026 18:51:43 +0000
Message-ID: <480117.patch.f440faaa51de@nixpkgs.nixlore.dev>
In-Reply-To: <480117@nixpkgs.nixlore.dev>
References: <480117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480117/commits/f440faaa51deb108c7ff27fb6a91642cd6e4c53f
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pg-schema-diff/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pg/pg-schema-diff/package.nix b/pkgs/by-name/pg/pg-schema-diff/package.nix
index e2f1d37d8e3a..47ac0af6335b 100644
--- a/pkgs/by-name/pg/pg-schema-diff/package.nix
+++ b/pkgs/by-name/pg/pg-schema-diff/package.nix
@@ -15,6 +15,10 @@ buildGoModule (finalAttrs: {
     hash = "sha256-MNuJS9zhTbF6FY1i5fF5VhX8pa+hVaQfdAaj3CKmG50=";
   };
 
+  subPackages = [
+    "cmd/pg-schema-diff"
+  ];
+
   nativeCheckInputs = [
     postgresql
   ];
