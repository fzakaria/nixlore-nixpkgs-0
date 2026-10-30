From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] home-assistant-custom-lovelace-modules.navbar-card: enable strictDeps
Date: Fri, 30 Oct 2026 21:15:19 +0000
Message-ID: <581139.patch.232ca064a117@nixpkgs.nixlore.dev>
In-Reply-To: <581139@nixpkgs.nixlore.dev>
References: <581139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581139/commits/232ca064a117265d27f0d1f9220d7b397d1228ce
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/navbar-card/package.nix           | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix
index 3cc52ae5db3c..7e428c9e7873 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/navbar-card/package.nix
@@ -19,10 +19,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-v9qXY/oRZ5CZjUcPH31jznQQtS/A6RjkMCTv0eTH1uQ=";
   };
 
+  strictDeps = true;
+
   node_modules = stdenv.mkDerivation {
     pname = "${finalAttrs.pname}-node_modules";
     inherit (finalAttrs) version src;
 
+    strictDeps = true;
+
     nativeBuildInputs = [
       bun
       writableTmpDirAsHomeHook
