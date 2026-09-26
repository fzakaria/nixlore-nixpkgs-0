From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jack-autoconnect: fix version, modernize
Date: Sat, 26 Sep 2026 21:43:19 +0000
Message-ID: <567252.patch.d9107ea2c8c8@nixpkgs.nixlore.dev>
In-Reply-To: <567252@nixpkgs.nixlore.dev>
References: <567252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567252/commits/d9107ea2c8c8a2735ea888b63229a46abd34dfb3
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jack-autoconnect/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ja/jack-autoconnect/package.nix b/pkgs/by-name/ja/jack-autoconnect/package.nix
index f46a4882b66b..09f70f8ddf51 100644
--- a/pkgs/by-name/ja/jack-autoconnect/package.nix
+++ b/pkgs/by-name/ja/jack-autoconnect/package.nix
@@ -10,7 +10,10 @@ stdenv.mkDerivation {
   pname = "jack_autoconnect";
 
   # It does not have any versions (yet?)
-  version = "unstable-2021-02-01";
+  version = "0-unstable-2021-02-01";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "kripton";
@@ -31,8 +34,10 @@ stdenv.mkDerivation {
   ];
 
   installPhase = ''
+    runHook preInstall
     mkdir -p -- "$out/bin"
     cp -- jack_autoconnect "$out/bin"
+    runHook postInstall
   '';
 
   meta = {
