From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.{kfilemetadata,kio-extras,kio-extras-kf5}: add dev output to stop propagating libappimage dev outputs
Date: Sun, 24 May 2026 01:10:38 +0000
Message-ID: <523499.patch.48f42b868a6e@nixpkgs.nixlore.dev>
In-Reply-To: <523499@nixpkgs.nixlore.dev>
References: <523499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523499/commits/48f42b868a6e0625803d4127176574bd9edbd157
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/frameworks/kfilemetadata/default.nix | 2 ++
 pkgs/kde/gear/kio-extras/default.nix          | 2 ++
 pkgs/kde/misc/kio-extras-kf5/default.nix      | 2 ++
 3 files changed, 6 insertions(+)

diff --git a/pkgs/kde/frameworks/kfilemetadata/default.nix b/pkgs/kde/frameworks/kfilemetadata/default.nix
index 9bd377380c18..4c0e11b8b567 100644
--- a/pkgs/kde/frameworks/kfilemetadata/default.nix
+++ b/pkgs/kde/frameworks/kfilemetadata/default.nix
@@ -12,6 +12,8 @@
 mkKdeDerivation {
   pname = "kfilemetadata";
 
+  outputs = [ "out" "dev" ];
+
   # Fix installing cmake files into wrong directory
   # FIXME(later): upstream
   patches = [ ./cmake-install-paths.patch ];
diff --git a/pkgs/kde/gear/kio-extras/default.nix b/pkgs/kde/gear/kio-extras/default.nix
index 70433f128e2e..cc52bb2b515d 100644
--- a/pkgs/kde/gear/kio-extras/default.nix
+++ b/pkgs/kde/gear/kio-extras/default.nix
@@ -19,6 +19,8 @@
 mkKdeDerivation {
   pname = "kio-extras";
 
+  outputs = [ "out" "dev" ];
+
   extraNativeBuildInputs = [
     pkg-config
     gperf
diff --git a/pkgs/kde/misc/kio-extras-kf5/default.nix b/pkgs/kde/misc/kio-extras-kf5/default.nix
index 9686c3fa5c44..c9f7c1a992bb 100644
--- a/pkgs/kde/misc/kio-extras-kf5/default.nix
+++ b/pkgs/kde/misc/kio-extras-kf5/default.nix
@@ -22,6 +22,8 @@ stdenv.mkDerivation rec {
   pname = "kio-extras-kf5";
   version = "24.02.2";
 
+  outputs = [ "out" "dev" ];
+
   src = fetchurl {
     url = "mirror://kde/stable/release-service/${version}/src/kio-extras-kf5-${version}.tar.xz";
     hash = "sha256-qar1jzuALINBu6HOuVBU+RUFnqRH9Z/8e5M8ynGxKsk=";
