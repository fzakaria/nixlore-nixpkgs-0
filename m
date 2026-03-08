From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uhttpd: move env variable into env for structuredAttrs
Date: Sun, 08 Mar 2026 21:27:02 +0000
Message-ID: <498034.patch.45e50a4737e8@nixpkgs.nixlore.dev>
In-Reply-To: <498034@nixpkgs.nixlore.dev>
References: <498034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498034/commits/45e50a4737e87254cd31c46d03caebe851fe1aec
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uh/uhttpd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/uh/uhttpd/package.nix b/pkgs/by-name/uh/uhttpd/package.nix
index 1326eb93aabf..c5293b422df7 100644
--- a/pkgs/by-name/uh/uhttpd/package.nix
+++ b/pkgs/by-name/uh/uhttpd/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-DLUA_SUPPORT=on"
   ];
 
-  NIX_LDFLAGS = "-lcrypt";
+  env.NIX_LDFLAGS = "-lcrypt";
 
   postInstall = ''
     wrapProgram $out/bin/uhttpd \
