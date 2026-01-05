From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gatling: fix build on gcc 15
Date: Mon, 05 Jan 2026 20:09:38 +0000
Message-ID: <477261.patch.d3a9ff2e353c@nixpkgs.nixlore.dev>
In-Reply-To: <477261@nixpkgs.nixlore.dev>
References: <477261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477261/commits/d3a9ff2e353cebb757bab9379df8f208272cba02
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gatling/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ga/gatling/package.nix b/pkgs/by-name/ga/gatling/package.nix
index 6bcb3eb735a5..ad5e17bf7a0b 100644
--- a/pkgs/by-name/ga/gatling/package.nix
+++ b/pkgs/by-name/ga/gatling/package.nix
@@ -44,6 +44,8 @@ stdenv.mkDerivation rec {
     make gatling
   '';
 
+  env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error=incompatible-pointer-types" ];
+
   meta = {
     description = "High performance web server";
     homepage = "http://www.fefe.de/gatling/";
