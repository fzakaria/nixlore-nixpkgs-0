From: "Ari Gato" <ar@is-a.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] masscan: fix wrapper
Date: Fri, 23 Jan 2026 12:43:29 +0000
Message-ID: <483057.patch.7e45ceaee1ab@nixpkgs.nixlore.dev>
In-Reply-To: <483057@nixpkgs.nixlore.dev>
References: <483057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483057/commits/7e45ceaee1ab5bd7cfed42002805d9e62157b605
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2be958d305af623076a869a59f374dd02f20f344)
---
 pkgs/by-name/ma/masscan/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/masscan/package.nix b/pkgs/by-name/ma/masscan/package.nix
index a89cf351475e..c3a3f658d3c9 100644
--- a/pkgs/by-name/ma/masscan/package.nix
+++ b/pkgs/by-name/ma/masscan/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
     install -Dm444 -t $out/share/licenses/masscan LICENSE
 
     wrapProgram $out/bin/masscan \
-      --prefix LD_LIBRARY_PATH : "${libpcap}/lib"
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libpcap ]}"
   '';
 
   doInstallCheck = true;
