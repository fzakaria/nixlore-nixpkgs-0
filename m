From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sneakerweb: init at 1.0.1-unstable-2026-07-05
Date: Mon, 06 Jul 2026 23:37:18 +0000
Message-ID: <539101.patch.2d88d872c6da@nixpkgs.nixlore.dev>
In-Reply-To: <539101@nixpkgs.nixlore.dev>
References: <539101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539101/commits/2d88d872c6da35fb24e8616680d09a4854cda73c
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Homepage: https://sneakerweb.org/
downloadPage: https://codeberg.org/worm-blossom/sneakerweb

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/sn/sneakerweb/package.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/sn/sneakerweb/package.nix

diff --git a/pkgs/by-name/sn/sneakerweb/package.nix b/pkgs/by-name/sn/sneakerweb/package.nix
new file mode 100644
index 000000000000..c7ee79fb9f0d
--- /dev/null
+++ b/pkgs/by-name/sn/sneakerweb/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromCodeberg,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sneakerweb";
+  version = "1.0.1-unstable-2026-07-05";
+
+  src = fetchFromCodeberg {
+    owner = "worm-blossom";
+    repo = "sneakerweb";
+    rev = "888cf132207a2bf0622a5633a2d347e9e910538c";
+    hash = "sha256-BXF+Iw2eSJPsiVkLrL0RaIqdJtp6yFwU8p9QO6tDDS8=";
+  };
+
+  cargoHash = "sha256-6miju3dsKTHlyt+YMJEIP+Ygpm/wQGW4EVCe7iwOi08=";
+
+  meta = {
+    description = "";
+    homepage = "https://sneakerweb.org/";
+    downloadPage = "https://codeberg.org/worm-blossom/sneakerweb";
+  };
+})
