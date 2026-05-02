From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.writers: fix toml test
Date: Sat, 02 May 2026 18:03:59 +0000
Message-ID: <515921.patch.1cdfe0bd00be@nixpkgs.nixlore.dev>
In-Reply-To: <515921@nixpkgs.nixlore.dev>
References: <515921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515921/commits/1cdfe0bd00be827a5c04c0ef866393160fcfc4a5
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to have been forgotten in
https://github.com/NixOS/nixpkgs/pull/512319
---
 pkgs/build-support/writers/test.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/writers/test.nix b/pkgs/build-support/writers/test.nix
index e39681865ab2..3b8b449d7585 100644
--- a/pkgs/build-support/writers/test.nix
+++ b/pkgs/build-support/writers/test.nix
@@ -471,7 +471,7 @@ recurseIntoAttrs {
     toml = expectDataEqual {
       file = writeTOML "data.toml" { hello = "world"; };
       expected = ''
-        hello = "world"
+        hello = 'world'
       '';
     };
 
