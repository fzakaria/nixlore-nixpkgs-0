From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] odin2: add updateScript
Date: Sun, 17 Aug 2025 09:05:19 +0000
Message-ID: <434419.patch.7714c4b411ee@nixpkgs.nixlore.dev>
In-Reply-To: <434419@nixpkgs.nixlore.dev>
References: <434419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434419/commits/7714c4b411ee524992e08826ece8ab9a3428145e
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odin2/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/od/odin2/package.nix b/pkgs/by-name/od/odin2/package.nix
index 272dddea2f06..b43d899d8b77 100644
--- a/pkgs/by-name/od/odin2/package.nix
+++ b/pkgs/by-name/od/odin2/package.nix
@@ -15,6 +15,7 @@
   libXrandr,
   libGL,
   gcc-unwrapped,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -78,6 +79,8 @@ stdenv.mkDerivation rec {
     cp -r CLAP/Odin2.clap $out/lib/clap
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Odin 2 Synthesizer Plugin";
     homepage = "https://thewavewarden.com/odin2";
