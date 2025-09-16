From: "NikSne" <commits@niksne.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotifywm: fix build
Date: Tue, 16 Sep 2025 06:39:17 +0000
Message-ID: <443349.patch.c6cc7bd59c05@nixpkgs.nixlore.dev>
In-Reply-To: <443349@nixpkgs.nixlore.dev>
References: <443349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443349/commits/c6cc7bd59c057741a44775df80ab2735bebf7927
X-GitHub-Login: NikSneMC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotifywm/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sp/spotifywm/package.nix b/pkgs/by-name/sp/spotifywm/package.nix
index eb15fdc1da68..a12a3f94b62b 100644
--- a/pkgs/by-name/sp/spotifywm/package.nix
+++ b/pkgs/by-name/sp/spotifywm/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   libX11,
+  libxcb,
   lndir,
   makeBinaryWrapper,
   spotify,
@@ -23,7 +24,10 @@ stdenv.mkDerivation {
     lndir
   ];
 
-  buildInputs = [ libX11 ];
+  buildInputs = [
+    libX11
+    libxcb
+  ];
 
   installPhase = ''
     runHook preInstall
