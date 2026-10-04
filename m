From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/38] phpExtensions.apcu: fix tests on darwin
Date: Sun, 04 Oct 2026 22:08:13 +0000
Message-ID: <570303.patch.8e5b4a988c35@nixpkgs.nixlore.dev>
In-Reply-To: <570303@nixpkgs.nixlore.dev>
References: <570303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570303/commits/8e5b4a988c359c60b1cd2993a0428affbb4617c2
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/apcu/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/php-packages/apcu/default.nix b/pkgs/development/php-packages/apcu/default.nix
index 35570d9f2028..93a299377a90 100644
--- a/pkgs/development/php-packages/apcu/default.nix
+++ b/pkgs/development/php-packages/apcu/default.nix
@@ -48,6 +48,9 @@ buildPecl {
     "dev"
   ];
 
+  # Tests launch the builtin webserver.
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     changelog = "https://github.com/krakjoe/apcu/releases/tag/v${version}";
     description = "Userland cache for PHP";
