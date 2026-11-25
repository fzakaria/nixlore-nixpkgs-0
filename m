From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] dnscrypt-proxy: enable local networking on darwin
Date: Wed, 25 Nov 2026 23:34:11 +0000
Message-ID: <593341.patch.e38020923603@nixpkgs.nixlore.dev>
In-Reply-To: <593341@nixpkgs.nixlore.dev>
References: <593341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593341/commits/e38020923603d7a278d68d1f4d7b88dd1ecd9ac6
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnscrypt-proxy/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/dn/dnscrypt-proxy/package.nix b/pkgs/by-name/dn/dnscrypt-proxy/package.nix
index 363c46cb82f5..92dfe06dadff 100644
--- a/pkgs/by-name/dn/dnscrypt-proxy/package.nix
+++ b/pkgs/by-name/dn/dnscrypt-proxy/package.nix
@@ -10,6 +10,8 @@ buildGoModule (finalAttrs: {
   pname = "dnscrypt-proxy";
   version = "2.1.21";
 
+  __darwinAllowLocalNetworking = true;
+
   vendorHash = null;
 
   src = fetchFromGitHub {
