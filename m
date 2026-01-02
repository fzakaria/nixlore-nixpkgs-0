From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libiodbc: fix build with gcc15
Date: Fri, 02 Jan 2026 18:56:26 +0000
Message-ID: <476332.patch.679615d3f2b9@nixpkgs.nixlore.dev>
In-Reply-To: <476332@nixpkgs.nixlore.dev>
References: <476332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476332/commits/679615d3f2b9573750284e851e9accaf4d4d2d79
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libiodbc/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libiodbc/package.nix b/pkgs/by-name/li/libiodbc/package.nix
index 5a699674b787..93c3ac3b9fc5 100644
--- a/pkgs/by-name/li/libiodbc/package.nix
+++ b/pkgs/by-name/li/libiodbc/package.nix
@@ -24,6 +24,10 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = lib.optionals useGTK [ gtk2 ];
 
+  # temporary workaround for compile error with GCC 15
+  # https://github.com/openlink/iODBC/issues/113
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   preBuild = ''
     export NIX_LDFLAGS_BEFORE="-rpath $out/lib"
   '';
