From: "Gabriel Tiossi" <mail@tioxy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] iproute2mac: 1.6.0 -> 1.7.2
Date: Thu, 02 Apr 2026 19:34:07 +0000
Message-ID: <506101.patch.1c87787faffe@nixpkgs.nixlore.dev>
In-Reply-To: <506101@nixpkgs.nixlore.dev>
References: <506101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506101/commits/1c87787faffe122dcddb5de021e56fd536921e78
X-GitHub-Login: stephenjudkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/iproute2mac/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ip/iproute2mac/package.nix b/pkgs/by-name/ip/iproute2mac/package.nix
index fda316a05fc9..d5f521081b6a 100644
--- a/pkgs/by-name/ip/iproute2mac/package.nix
+++ b/pkgs/by-name/ip/iproute2mac/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "iproute2mac";
-  version = "1.6.0";
+  version = "1.7.2";
 
   src = fetchFromGitHub {
     owner = "brona";
     repo = "iproute2mac";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aemeZnZlnmIKdLz5Myjn51dYTvfovFPQeytJbNxbI4E=";
+    hash = "sha256-EmuMF1hvS8wqhimBZ+Nyo+ChPG5FtbbGciquHl54j8k=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -39,8 +39,10 @@ stdenv.mkDerivation (finalAttrs: {
     install -D -m 755 src/iproute2mac.py $out/libexec/iproute2mac.py
     install -D -m 755 src/ip.py $out/libexec/ip
     install -D -m 755 src/bridge.py $out/libexec/bridge
+    install -D -m 755 src/ss.py $out/libexec/ss
     makeWrapper $out/libexec/ip $out/bin/ip
     makeWrapper $out/libexec/bridge $out/bin/bridge
+    makeWrapper $out/libexec/ss $out/bin/ss
 
     runHook postInstall
   '';
