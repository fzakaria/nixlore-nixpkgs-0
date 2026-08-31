From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hdl-dump: fix version, modernize
Date: Mon, 31 Aug 2026 21:44:22 +0000
Message-ID: <558574.patch.a58571c1d259@nixpkgs.nixlore.dev>
In-Reply-To: <558574@nixpkgs.nixlore.dev>
References: <558574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558574/commits/a58571c1d2593f9a7453ad73892c7264a026bfc3
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdl-dump/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hd/hdl-dump/package.nix b/pkgs/by-name/hd/hdl-dump/package.nix
index d2bcb1944e0f..e8444696f962 100644
--- a/pkgs/by-name/hd/hdl-dump/package.nix
+++ b/pkgs/by-name/hd/hdl-dump/package.nix
@@ -6,7 +6,10 @@
 
 stdenv.mkDerivation {
   pname = "hdl-dump";
-  version = "unstable-2022-09-19";
+  version = "47-unstable-2022-09-19";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "ps2homebrew";
@@ -18,7 +21,9 @@ stdenv.mkDerivation {
   makeFlags = [ "RELEASE=yes" ];
 
   installPhase = ''
+    runHook preInstall
     install -Dm755 hdl_dump -t $out/bin
+    runHook postInstall
   '';
 
   meta = {
