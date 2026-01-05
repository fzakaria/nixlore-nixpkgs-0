From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] openrgb: assert udev rules do not reference /usr/bin/env
Date: Mon, 05 Jan 2026 16:08:35 +0000
Message-ID: <477198.patch.8181e8b73108@nixpkgs.nixlore.dev>
In-Reply-To: <477198@nixpkgs.nixlore.dev>
References: <477198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477198/commits/8181e8b731086db80f4c426370a88e7c530448a9
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrgb/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/op/openrgb/package.nix b/pkgs/by-name/op/openrgb/package.nix
index 4505f4cce73e..b17b02be65b9 100644
--- a/pkgs/by-name/op/openrgb/package.nix
+++ b/pkgs/by-name/op/openrgb/package.nix
@@ -57,6 +57,11 @@ stdenv.mkDerivation (finalAttrs: {
 
     HOME=$TMPDIR $out/bin/openrgb --help > /dev/null
 
+    if grep -R /usr/bin/env "$out/lib/udev/rules.d"; then
+      echo "Error: udev rules must not reference /usr/bin/env"
+      exit 1
+    fi
+
     runHook postInstallCheck
   '';
 
