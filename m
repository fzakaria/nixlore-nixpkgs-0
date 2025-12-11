From: "Brian May" <brian@linuxpenguins.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openobserve: require +aes,+sse2 to fix build error
Date: Thu, 11 Dec 2025 22:46:07 +0000
Message-ID: <470004.patch.26708d986254@nixpkgs.nixlore.dev>
In-Reply-To: <470004@nixpkgs.nixlore.dev>
References: <470004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470004/commits/26708d986254c4d2e0e736412cea1560ef143997
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes: #466672
---
 pkgs/by-name/op/openobserve/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/openobserve/package.nix b/pkgs/by-name/op/openobserve/package.nix
index 41eb24d79708..0da357e2fbef 100644
--- a/pkgs/by-name/op/openobserve/package.nix
+++ b/pkgs/by-name/op/openobserve/package.nix
@@ -89,6 +89,8 @@ rustPlatform.buildRustPackage {
     GIT_VERSION = src.tag;
     GIT_COMMIT_HASH = "builtByNix";
     GIT_BUILD_DATE = "1970-01-01T00:00:00Z";
+
+    RUSTFLAGS = "-C target-feature=+aes,+sse2";
   };
 
   # requires network access or filesystem mutations
