From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/38] phpExtensions.zlib: fix tests on darwin
Date: Sun, 04 Oct 2026 22:08:14 +0000
Message-ID: <570303.patch.088f0f3798b0@nixpkgs.nixlore.dev>
In-Reply-To: <570303@nixpkgs.nixlore.dev>
References: <570303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570303/commits/088f0f3798b0bc0dd82720fc1a4bf8d34348bf62
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 5969439872af..cd96feeb3c01 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -795,6 +795,8 @@ lib.makeScope pkgs.newScope (
               configureFlags = [
                 "--with-zlib"
               ];
+              # Tests launch the builtin webserver.
+              __darwinAllowLocalNetworking = true;
             }
           ]
           ++ lib.optionals (lib.versionOlder php.version "8.3") [
