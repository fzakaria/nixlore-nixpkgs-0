From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] texpresso: add unstableGitUpdater script
Date: Fri, 11 Sep 2026 02:08:29 +0000
Message-ID: <562080.patch.e6e7b43cb810@nixpkgs.nixlore.dev>
In-Reply-To: <562080@nixpkgs.nixlore.dev>
References: <562080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562080/commits/e6e7b43cb8107648639ac73d15067c80181286a6
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/texpresso/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/te/texpresso/package.nix b/pkgs/by-name/te/texpresso/package.nix
index 084b8a791b86..b8f4438f32f7 100644
--- a/pkgs/by-name/te/texpresso/package.nix
+++ b/pkgs/by-name/te/texpresso/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  unstableGitUpdater,
 
   # nativeBuildInputs
   makeWrapper,
@@ -73,6 +74,10 @@ stdenv.mkDerivation (finalAttrs: {
     ];
   };
 
+  passthru.updateScript = unstableGitUpdater {
+    tagPrefix = "v";
+  };
+
   installPhase = ''
     runHook preInstall
     install -D -t "$out/bin/" "build/texpresso"
