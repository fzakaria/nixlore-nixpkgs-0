From: "OpalAayan" <mineraayan04569@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] style: format code with nixfmt
Date: Tue, 03 Feb 2026 21:44:33 +0000
Message-ID: <486697.patch.b10183f3617f@nixpkgs.nixlore.dev>
In-Reply-To: <486697@nixpkgs.nixlore.dev>
References: <486697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486697/commits/b10183f3617f1f98b1acdb805d15d66f64ee9b06
X-GitHub-Login: OpalAayan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix             |  6 ++++++
 pkgs/by-name/sn/snappy-switcher/package.nix | 18 +++++++++++++++---
 2 files changed, 21 insertions(+), 3 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 16e0a385c0b8..da1aa083afe5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19839,6 +19839,12 @@
     name = "Oops418";
     githubId = 93655215;
   };
+  OpalAayan = {
+    email = "YougurtMyFace@proton.me";
+    github = "OpalAayan";
+    githubId = 169937134;
+    name = "OpalAayan";
+  };
   opeik = {
     email = "sandro@stikic.com";
     github = "opeik";
diff --git a/pkgs/by-name/sn/snappy-switcher/package.nix b/pkgs/by-name/sn/snappy-switcher/package.nix
index d2301a51d7c3..140111457226 100644
--- a/pkgs/by-name/sn/snappy-switcher/package.nix
+++ b/pkgs/by-name/sn/snappy-switcher/package.nix
@@ -63,11 +63,23 @@ stdenv.mkDerivation (finalAttrs: {
     # Install and wrap scripts
     install -m 755 scripts/snappy-wrapper.sh $out/bin/snappy-wrapper
     wrapProgram $out/bin/snappy-wrapper \
-      --prefix PATH : ${lib.makeBinPath [ coreutils gnugrep gnused ]}
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          gnugrep
+          gnused
+        ]
+      }
 
     install -m 755 scripts/install-config.sh $out/bin/snappy-install-config
     wrapProgram $out/bin/snappy-install-config \
-      --prefix PATH : ${lib.makeBinPath [ coreutils gnugrep gnused ]}
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          gnugrep
+          gnused
+        ]
+      }
 
     runHook postInstall
   '';
@@ -77,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/OpalAayan/snappy-switcher";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [OpalAayan];
+    maintainers = with lib.maintainers; [ OpalAayan ];
     mainProgram = "snappy-switcher";
   };
 })
