From: "keithxc" <75361919+keithxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] deskport: satisfy new-package checks and set maintainer contact
Date: Sun, 27 Sep 2026 07:31:46 +0000
Message-ID: <567358.patch.11fc6c6d811a@nixpkgs.nixlore.dev>
In-Reply-To: <567358@nixpkgs.nixlore.dev>
References: <567358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567358/commits/11fc6c6d811a52766ea433e132fc13d8b11323c8
X-GitHub-Login: keithxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable strict dependencies and structured attributes, classify Vulkan headers as target dependencies, and use the maintainer-provided contact email.

Assisted-by: OpenAI Codex (GPT-6)
---
 maintainers/maintainer-list.nix      | 2 +-
 pkgs/by-name/de/deskport/package.nix | 4 +++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b997fe8d5e99..d9f03849a640 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14886,7 +14886,7 @@
   };
   keithxc = {
     name = "Keith";
-    email = "keithxc@users.noreply.github.com";
+    email = "keithxc@icloud.com";
     github = "keithxc";
     githubId = 75361919;
   };
diff --git a/pkgs/by-name/de/deskport/package.nix b/pkgs/by-name/de/deskport/package.nix
index 0ea91e458c15..972ab91036cd 100644
--- a/pkgs/by-name/de/deskport/package.nix
+++ b/pkgs/by-name/de/deskport/package.nix
@@ -31,6 +31,8 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "deskport";
   version = "0.6.3";
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "keithxc";
@@ -76,10 +78,10 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qmake
     qt6.wrapQtAppsHook
     pkg-config
-    vulkan-headers
   ];
 
   buildInputs = [
+    vulkan-headers
     pipewire
     SDL2
     SDL2_ttf
