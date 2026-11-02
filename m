From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] way-displays: 1.15.0 -> 2.0.1
Date: Mon, 02 Nov 2026 21:22:48 +0000
Message-ID: <582419.patch.abc47806b439@nixpkgs.nixlore.dev>
In-Reply-To: <582419@nixpkgs.nixlore.dev>
References: <582419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582419/commits/abc47806b4397670a579f9d76d348193ba1cbc50
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md     | 2 ++
 pkgs/by-name/wa/way-displays/package.nix | 8 ++++----
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 7fb9fd8bf314..f12a6a0359bc 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -313,6 +313,8 @@
 
 - `profile-sync-daemon` has been updated from `0.6.50` to `7.0.4`. This means that tmpfs mounting options other than overlayfs are not supported anymore (breaking change in `7.0.0`).
 
+- `way-displays` was updated to `2.x.x`, which introduces [breaking changes in the IPC protocol](https://github.com/alex-courtis/way-displays/wiki/Version-2.0.0-Changes#ipc).
+
 - `texlive.combine` is deprecated and scheduled for removal in 27.05. Please migrate to `texliveSmall.withPackages` (see [](#sec-language-texlive-user-guide)).
 
 - `katex` has been updated from 0.16 to 0.18 and has introduced breaking changes.  See upstream changelog for details: [0.17.0](https://github.com/KaTeX/KaTeX/releases/tag/v0.17.0), [0.18.0](https://github.com/KaTeX/KaTeX/releases/tag/v0.18.0).
diff --git a/pkgs/by-name/wa/way-displays/package.nix b/pkgs/by-name/wa/way-displays/package.nix
index eb43eb9ec245..7a9d72b2e86f 100644
--- a/pkgs/by-name/wa/way-displays/package.nix
+++ b/pkgs/by-name/wa/way-displays/package.nix
@@ -6,18 +6,18 @@
   wayland-scanner,
   wayland,
   libinput,
-  yaml-cpp,
+  libyaml,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "way-displays";
-  version = "1.15.0";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "alex-courtis";
     repo = "way-displays";
     rev = finalAttrs.version;
-    sha256 = "sha256-M1d6o4mODnFNInSt0GL1aCUcRU9VBVhHFQuwTrw6zY4=";
+    sha256 = "sha256-OHIztOHxqkGuOCaNn/1w+qHSZAw7PrVOeXKRAsqJYTk=";
   };
 
   strictDeps = true;
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     wayland
-    yaml-cpp
+    libyaml
     libinput
   ];
 
