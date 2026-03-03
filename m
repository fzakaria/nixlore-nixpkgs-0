From: "Benjamin Doron" <benjamin.doron@9elements.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/modsecurity-crs: 3.3.4 -> 4.24.0
Date: Tue, 03 Mar 2026 20:00:51 +0000
Message-ID: <496319.patch.31b7cd3b1277@nixpkgs.nixlore.dev>
In-Reply-To: <496319@nixpkgs.nixlore.dev>
References: <496319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496319/commits/31b7cd3b127728100e108d8c37c473a49ce8459c
X-GitHub-Login: benjamindoron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Benjamin Doron <benjamin.doron@9elements.com>
---
 doc/release-notes/rl-2605.section.md        | 2 ++
 pkgs/by-name/mo/modsecurity-crs/package.nix | 6 +++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index 0554d2c3e90f..f84eb7bf3eb6 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -74,6 +74,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `modsecurity-crs` has been updated from v3 to v4. You may need to integrate changes into your crs-setup.conf file.
+
 - `xfce.mkXfceDerivation` has been deprecated (i.e. conditioned behind `nixpkgs.config.allowAliases`)
   and will be removed in NixOS 26.11, please use `stdenv.mkDerivation` directly. You can migrate by
   adding `pkg-config`, `xfce4-dev-tools`, and `wrapGAppsHook3` to your `nativeBuildInputs` and
diff --git a/pkgs/by-name/mo/modsecurity-crs/package.nix b/pkgs/by-name/mo/modsecurity-crs/package.nix
index d17eb2eb5e51..a6c9c61b0ee1 100644
--- a/pkgs/by-name/mo/modsecurity-crs/package.nix
+++ b/pkgs/by-name/mo/modsecurity-crs/package.nix
@@ -5,21 +5,21 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "3.3.4";
   pname = "modsecurity-crs";
+  version = "4.24.0";
 
   src = fetchFromGitHub {
     owner = "coreruleset";
     repo = "coreruleset";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-WDJW4K85YdHrw9cys3LrnZUoTxc0WhiuCW6CiC1cAbk=";
+    sha256 = "sha256-BUkeQPXjS5t+UQEBjj2p0SC89q38xDLOcnsSshcgdFg=";
   };
 
   installPhase = ''
     install -D -m444 -t $out/rules ${finalAttrs.src}/rules/*.conf
     install -D -m444 -t $out/rules ${finalAttrs.src}/rules/*.data
     install -D -m444 -t $out/share/doc/modsecurity-crs ${finalAttrs.src}/*.md
-    install -D -m444 -t $out/share/doc/modsecurity-crs ${finalAttrs.src}/{CHANGES,INSTALL,LICENSE}
+    install -D -m444 -t $out/share/doc/modsecurity-crs ${finalAttrs.src}/LICENSE
     install -D -m444 -t $out/share/modsecurity-crs ${finalAttrs.src}/rules/*.example
     install -D -m444 -t $out/share/modsecurity-crs ${finalAttrs.src}/crs-setup.conf.example
     cat > $out/share/modsecurity-crs/modsecurity-crs.load.example <<EOF
