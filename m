From: "Grisha Shipunov" <blame@oxapentane.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] multimon-ng: fix build with cmake4
Date: Mon, 20 Oct 2025 15:31:15 +0000
Message-ID: <453890.patch.d81da59b3342@nixpkgs.nixlore.dev>
In-Reply-To: <453890@nixpkgs.nixlore.dev>
References: <453890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453890/commits/d81da59b334287de21cf11eb3bf6a420716db506
X-GitHub-Login: gshipunov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/multimon-ng/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/mu/multimon-ng/package.nix b/pkgs/by-name/mu/multimon-ng/package.nix
index ce1289e9a50c..fea28eb14143 100644
--- a/pkgs/by-name/mu/multimon-ng/package.nix
+++ b/pkgs/by-name/mu/multimon-ng/package.nix
@@ -7,6 +7,7 @@
   libX11,
   makeWrapper,
   sox,
+  fetchpatch,
 }:
 
 stdenv.mkDerivation rec {
@@ -20,6 +21,13 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-/2NHUlAojDamNq/EVs8hoBYVikPLAFFFu/2syG4Xo4U=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/EliasOenal/multimon-ng/commit/1c111e83053e9e78ba568463cc015edadf77ed5f.diff";
+      hash = "sha256-gW9ihUn3rZcyurbu7+IhkWSotqWlJsHdeFHu12oVld4=";
+    })
+  ];
+
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     libpulseaudio
     libX11
