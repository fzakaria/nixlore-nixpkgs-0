From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osmo: fix build with gcc15
Date: Sun, 03 May 2026 18:52:19 +0000
Message-ID: <516189.patch.b50d82042a59@nixpkgs.nixlore.dev>
In-Reply-To: <516189@nixpkgs.nixlore.dev>
References: <516189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516189/commits/b50d82042a594b20e1f2c385ac48e7c1636bb27e
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osmo/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/os/osmo/package.nix b/pkgs/by-name/os/osmo/package.nix
index 7774914673f7..85f21505a7d1 100644
--- a/pkgs/by-name/os/osmo/package.nix
+++ b/pkgs/by-name/os/osmo/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchDebianPatch,
   pkg-config,
   gtk3,
   libxml2,
@@ -24,6 +25,16 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "19h3dnjgqbawnvgnycyp4n5b6mjsp5zghn3b69b6f3xa3fyi32qy";
   };
 
+  patches = [
+    (fetchDebianPatch {
+      pname = "osmo";
+      version = "0.4.4";
+      debianRevision = "3";
+      patch = "gcc-15.patch";
+      hash = "sha256-2T34wYczOTc57tjt3w91q8TDtQZqLpwYOsr8JKpYs0c=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     gettext
