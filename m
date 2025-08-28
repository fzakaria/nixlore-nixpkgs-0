From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] revive: fix vendorHash mismatch on darwin
Date: Thu, 28 Aug 2025 14:31:44 +0000
Message-ID: <437931.patch.62c7d4866edb@nixpkgs.nixlore.dev>
In-Reply-To: <437931@nixpkgs.nixlore.dev>
References: <437931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437931/commits/62c7d4866edb53d27273d2deef857662ef2084bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/re/revive/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/revive/package.nix b/pkgs/by-name/re/revive/package.nix
index 8d16be723f79..7d220ff3ad35 100644
--- a/pkgs/by-name/re/revive/package.nix
+++ b/pkgs/by-name/re/revive/package.nix
@@ -24,7 +24,8 @@ buildGoModule rec {
       rm -rf $out/.git
     '';
   };
-  vendorHash = "sha256-0MMkIXhZbL6fCYxsIXUenMYVwu9i4KvxxMUh5QjfoN0=";
+  proxyVendor = true;
+  vendorHash = "sha256-SCZvPVPf0HSS3BLlp+BK53PGupmHXFYsOk7WT5WXXxU=";
 
   ldflags = [
     "-s"
