From: "Tony Wasserka" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] domoticz: add dzVents directory to installPhase copies
Date: Thu, 17 Sep 2026 19:18:34 +0000
Message-ID: <564316.patch.932ff85419c3@nixpkgs.nixlore.dev>
In-Reply-To: <564316@nixpkgs.nixlore.dev>
References: <564316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564316/commits/932ff85419c324539dedfee200d0d506db5d16a8
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required for Lua scripts. Without it, domoticz will spam an error
per minute to journald about `dzVents/runtime/dzVents.lua` not existing.
---
 pkgs/by-name/do/domoticz/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/do/domoticz/package.nix b/pkgs/by-name/do/domoticz/package.nix
index c78e170c21ec..33d790cb0283 100644
--- a/pkgs/by-name/do/domoticz/package.nix
+++ b/pkgs/by-name/do/domoticz/package.nix
@@ -73,6 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r $src/Config $out/share/domoticz
     cp -r $src/scripts $out/share/domoticz
     cp -r $src/plugins $out/share/domoticz
+    cp -r $src/dzVents $out/share/domoticz
 
     mkdir -p $out/bin
     cp domoticz $out/bin
