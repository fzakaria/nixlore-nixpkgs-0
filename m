From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] php: use `lib.optionals`
Date: Fri, 21 Nov 2025 17:16:18 +0000
Message-ID: <463814.patch.72d20c4eb456@nixpkgs.nixlore.dev>
In-Reply-To: <463814@nixpkgs.nixlore.dev>
References: <463814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463814/commits/72d20c4eb4564e4849024d20eb2b6e95b3b3d21f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 0167a4ffa899..ad23626cfc6e 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -587,10 +587,10 @@ lib.makeScope pkgs.newScope (
               buildInputs = [
                 pcre2
               ]
-              ++ lib.optional (
+              ++ lib.optionals (
                 !stdenv.hostPlatform.isDarwin && lib.meta.availableOn stdenv.hostPlatform valgrind
-              ) valgrind.dev;
-              configureFlags = lib.optional php.ztsSupport "--disable-opcache-jit";
+              ) [ valgrind.dev ];
+              configureFlags = lib.optionals php.ztsSupport [ "--disable-opcache-jit" ];
               zendExtension = true;
               postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
                 # Tests are flaky on darwin
