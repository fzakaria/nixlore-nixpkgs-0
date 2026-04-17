From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ciao: fix dangling symlinks
Date: Fri, 17 Apr 2026 06:53:49 +0000
Message-ID: <510796.patch.dd55d55dc1e3@nixpkgs.nixlore.dev>
In-Reply-To: <510796@nixpkgs.nixlore.dev>
References: <510796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510796/commits/dd55d55dc1e34be371852353ea50f87c206fd8fc
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/ciao/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ci/ciao/package.nix b/pkgs/by-name/ci/ciao/package.nix
index f65f9c758114..bcce66ef8d3b 100644
--- a/pkgs/by-name/ci/ciao/package.nix
+++ b/pkgs/by-name/ci/ciao/package.nix
@@ -14,6 +14,12 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-jsHz50+R/bs19ees3kKYalYk72ET9eSAAUY7QogI0go=";
   };
 
+  postPatch = ''
+    # hotfix https://github.com/ciao-lang/ciao/issues/122
+    substituteInPlace builder/sh_src/build_car.sh \
+      --replace-fail 'ln -s "$i" "$b"' 'ln -sr "$i" "$b"'
+  '';
+
   configurePhase = ''
     ./ciao-boot.sh configure --instype=global --prefix=$prefix
   '';
