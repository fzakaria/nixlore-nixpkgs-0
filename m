From: "Guillaume Fournier" <me@guif.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] qlcplus: add updateScript
Date: Sat, 17 Oct 2026 08:31:11 +0000
Message-ID: <575180.patch.3a7bb63df20f@nixpkgs.nixlore.dev>
In-Reply-To: <575180@nixpkgs.nixlore.dev>
References: <575180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575180/commits/3a7bb63df20fc33754b961aa64d818c3c72e2063
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ql/qlcplus/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ql/qlcplus/package.nix b/pkgs/by-name/ql/qlcplus/package.nix
index 5768d7a7fc74..6f73de9a68a2 100644
--- a/pkgs/by-name/ql/qlcplus/package.nix
+++ b/pkgs/by-name/ql/qlcplus/package.nix
@@ -15,6 +15,7 @@
   libsndfile,
   fftw,
   libgpiod,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -96,6 +97,11 @@ stdenv.mkDerivation rec {
     ln -sf $out/lib/*/libqlcplus* $out/lib
   '';
 
+  passthru.updateScript = nix-update-script {
+    # Tags look like QLC+_5.3.0
+    extraArgs = [ "--version-regex=^QLC\\+_(.*)$" ];
+  };
+
   meta = {
     description = "Free and cross-platform software to control DMX or analog lighting systems like moving heads, dimmers, scanners etc";
     maintainers = with lib.maintainers; [
