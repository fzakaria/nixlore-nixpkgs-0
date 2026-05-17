From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libass: avoid mass rebuilds on darwin
Date: Sun, 17 May 2026 02:18:07 +0000
Message-ID: <521144.patch.9970234e11de@nixpkgs.nixlore.dev>
In-Reply-To: <521144@nixpkgs.nixlore.dev>
References: <521144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521144/commits/9970234e11de1412d8d81618c8433f39d30d687d
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libass/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libass/package.nix b/pkgs/by-name/li/libass/package.nix
index f7f499b66af4..61b8611327f0 100644
--- a/pkgs/by-name/li/libass/package.nix
+++ b/pkgs/by-name/li/libass/package.nix
@@ -45,7 +45,8 @@ stdenv.mkDerivation (finalAttrs: {
     harfbuzz
   ]
   ++ lib.optional fontconfigSupport fontconfig
-  ++ lib.optional stdenv.hostPlatform.isDarwin libiconv;
+  # TODO: remove dep after branchoff (in darwin stdenv)
+  ++ lib.optional stdenv.hostPlatform.isDarwin libiconv.out;
 
   meta = {
     description = "Portable ASS/SSA subtitle renderer";
