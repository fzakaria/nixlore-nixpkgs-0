From: =?utf-8?q?Andr=C3=A9-Patrick_Bubel?= <code@apb.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s-tar: force '-std=c89' so it builds with recent compilers
Date: Sun, 24 Aug 2025 16:05:32 +0000
Message-ID: <436514.patch.2d01080cdea6@nixpkgs.nixlore.dev>
In-Reply-To: <436514@nixpkgs.nixlore.dev>
References: <436514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436514/commits/2d01080cdea6843b20d396bf2a067be4a6991c1c
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s-/s-tar/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/s-/s-tar/package.nix b/pkgs/by-name/s-/s-tar/package.nix
index b6782f7f14ce..13cfb3dbefd1 100644
--- a/pkgs/by-name/s-/s-tar/package.nix
+++ b/pkgs/by-name/s-/s-tar/package.nix
@@ -15,6 +15,7 @@ stdenv.mkDerivation rec {
   preConfigure = "rm configure";
   preBuild = "sed 's_/bin/__g' -i RULES/*";
   makeFlags = [ "GMAKE_NOWARN=true" ];
+  env.NIX_CFLAGS_COMPILE = "-std=c89";
   installFlags = [
     "DESTDIR=$(out)"
     "INS_BASE=/"
