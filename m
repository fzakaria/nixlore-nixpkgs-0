From: "ShouviT" <showhy@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpmextract: set pname and version
Date: Sat, 15 Aug 2026 20:38:08 +0000
Message-ID: <553105.patch.b7ef7ee1d805@nixpkgs.nixlore.dev>
In-Reply-To: <553105@nixpkgs.nixlore.dev>
References: <553105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553105/commits/b7ef7ee1d80546e654a09432ece81c7f49ef9dbd
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpmextract/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rp/rpmextract/package.nix b/pkgs/by-name/rp/rpmextract/package.nix
index d161f6f55c7a..72eec7161fd5 100644
--- a/pkgs/by-name/rp/rpmextract/package.nix
+++ b/pkgs/by-name/rp/rpmextract/package.nix
@@ -7,7 +7,8 @@
 }:
 
 stdenv.mkDerivation {
-  name = "rpmextract";
+  pname = "rpmextract";
+  inherit (rpm) version;
 
   buildCommand = ''
     install -Dm755 $script $out/bin/rpmextract
