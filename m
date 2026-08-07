From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libxfont_2: keep the fontserver support
Date: Fri, 07 Aug 2026 08:42:31 +0000
Message-ID: <550123.patch.fb2be328b4a8@nixpkgs.nixlore.dev>
In-Reply-To: <550123@nixpkgs.nixlore.dev>
References: <550123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550123/commits/fb2be328b4a8e1af95a5667de83888e230af6dfc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update in the previous commit disabled fontserver support:
https://lists.x.org/archives/xorg-announce/2026-August/003735.html
> Fontservers have been deprecated for many years and the vast
> majority of users will not notice this changed default
> (Debian has built with --disable-fc for years).

On 26.05 we might better keep it by explicitly passing `--enable-fc`.
Not-cherry-picked-because: we don't need that much compat on nixpkgs master.
---
 pkgs/by-name/li/libxfont_2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libxfont_2/package.nix b/pkgs/by-name/li/libxfont_2/package.nix
index beb3abd0d329..bc610cd139ce 100644
--- a/pkgs/by-name/li/libxfont_2/package.nix
+++ b/pkgs/by-name/li/libxfont_2/package.nix
@@ -41,6 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs = [ xorgproto ];
 
+  configureFlags = [ "--enable-fc" ];
+
   passthru = {
     updateScript = writeScript "update-${finalAttrs.pname}" ''
       #!/usr/bin/env nix-shell
