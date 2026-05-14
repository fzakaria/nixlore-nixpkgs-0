From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/roundcube: use python assertion for inspecting response
Date: Thu, 14 May 2026 16:30:15 +0000
Message-ID: <520143.patch.e9d0fe01f739@nixpkgs.nixlore.dev>
In-Reply-To: <520143@nixpkgs.nixlore.dev>
References: <520143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520143/commits/e9d0fe01f739a28769ed5605d450377d8a3d81a9
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That way we always see what's being returned.
---
 nixos/tests/roundcube.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/roundcube.nix b/nixos/tests/roundcube.nix
index fd9c72915943..48e7fa59b4ef 100644
--- a/nixos/tests/roundcube.nix
+++ b/nixos/tests/roundcube.nix
@@ -33,6 +33,6 @@
     roundcube.wait_for_unit("postgresql.target")
     roundcube.wait_for_unit("phpfpm-roundcube.service")
     roundcube.wait_for_unit("nginx.service")
-    roundcube.succeed("curl -sSfL http://roundcube/ | grep 'Keep me logged in'")
+    t.assertIn("Keep me logged in", roundcube.succeed("curl -sSfL http://roundcube/"))
   '';
 }
