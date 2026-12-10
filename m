From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cosmic-bg: patch fhs path in new default configurations
Date: Thu, 10 Dec 2026 18:19:50 +0000
Message-ID: <600449.patch.6ce8b8c3ebf6@nixpkgs.nixlore.dev>
In-Reply-To: <600449@nixpkgs.nixlore.dev>
References: <600449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600449/commits/6ce8b8c3ebf697e53016432b9f8e0723c08ba1ca
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210181950.OyzghFKghcMqLHsIpVX6S-vi-pkB8QXVLgdxR6dDphQ@z>

---
 pkgs/by-name/co/cosmic-bg/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-bg/package.nix b/pkgs/by-name/co/cosmic-bg/package.nix
index 206259bfbf34..6c9fda1a141a 100644
--- a/pkgs/by-name/co/cosmic-bg/package.nix
+++ b/pkgs/by-name/co/cosmic-bg/package.nix
@@ -25,9 +25,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   postPatch = ''
-    substituteInPlace config/src/lib.rs data/v1/all \
+    substituteInPlace config/src/lib.rs data/v1/all data/dark/v1/all \
       --replace-fail '/usr/share/backgrounds/cosmic/system76-cosmic-dark.png' \
       "${cosmic-theme-bundles}/share/backgrounds/cosmic/system76-cosmic-dark.png"
+    substituteInPlace data/light/v1/all \
+      --replace-fail '/usr/share/backgrounds/cosmic/system76-cosmic-light.png' \
+      "${cosmic-theme-bundles}/share/backgrounds/cosmic/system76-cosmic-light.png"
   '';
 
   cargoHash = "sha256-ZMuBFfNzzj4Tr+MBxQ+mBU0VGi3NdJ+o2RlmW3yrGXo=";
