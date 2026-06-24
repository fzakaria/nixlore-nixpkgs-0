From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.weather-radar-card: fix icons loading
Date: Wed, 24 Jun 2026 16:19:09 +0000
Message-ID: <534997.patch.34f1f566eb6e@nixpkgs.nixlore.dev>
In-Reply-To: <534997@nixpkgs.nixlore.dev>
References: <534997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534997/commits/34f1f566eb6e6030e4fcecbf81e5183245cfe206
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/weather-radar-card/package.nix   | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/weather-radar-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/weather-radar-card/package.nix
index 27d07166f0f1..3cbdb19ab8f9 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/weather-radar-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/weather-radar-card/package.nix
@@ -16,6 +16,11 @@ buildNpmPackage (finalAttrs: {
     hash = "sha256-ZEd27lt5S7pnGGzTnxLV6voEpzXjvRjubjmusLuISZg=";
   };
 
+  postPatch = ''
+    substituteInPlace src/radar-toolbar.ts \
+      --replace-fail "/local/community/weather-radar-card/" "/local/nixos-lovelace-modules/"
+  '';
+
   npmDepsFetcherVersion = 2;
   npmFlags = [ "--legacy-peer-deps" ];
   npmDepsHash = "sha256-S3PZOcKBseohCKOUSRFCQj6fAJTrZLRD5916iB35rrc=";
