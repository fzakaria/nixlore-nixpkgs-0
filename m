From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ytalk: fix build with gcc15
Date: Sat, 18 Apr 2026 16:14:54 +0000
Message-ID: <511180.patch.46b7ed6a9d49@nixpkgs.nixlore.dev>
In-Reply-To: <511180@nixpkgs.nixlore.dev>
References: <511180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511180/commits/46b7ed6a9d49a6b45cd226cc012dd4413cc5493e
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/ytalk/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/yt/ytalk/package.nix b/pkgs/by-name/yt/ytalk/package.nix
index df1088382fbc..b51cb196f4c6 100644
--- a/pkgs/by-name/yt/ytalk/package.nix
+++ b/pkgs/by-name/yt/ytalk/package.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ ncurses ];
 
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   meta = {
     homepage = "http://ytalk.ourproject.org";
     description = "Terminal based talk client";
