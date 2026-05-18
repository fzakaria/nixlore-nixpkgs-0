From: "Philippe Laflamme" <philippe.laflamme@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ustreamer: include `python` executable in nativeBuildInputs
Date: Mon, 18 May 2026 15:18:34 +0000
Message-ID: <521619.patch.160f8ff34ca7@nixpkgs.nixlore.dev>
In-Reply-To: <521619@nixpkgs.nixlore.dev>
References: <521619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521619/commits/160f8ff34ca796fdbc784d32be2c8bd482a94324
X-GitHub-Login: plaflamme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems necessary when cross-compiling.
---
 pkgs/by-name/us/ustreamer/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/us/ustreamer/package.nix b/pkgs/by-name/us/ustreamer/package.nix
index 296f2b34a4f8..de7f2be8d506 100644
--- a/pkgs/by-name/us/ustreamer/package.nix
+++ b/pkgs/by-name/us/ustreamer/package.nix
@@ -62,7 +62,13 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     pkg-config
     which
-  ];
+  ]
+  ++ lib.optionals withPython (
+    with python3Packages;
+    [
+      python
+    ]
+  );
 
   makeFlags = [
     "PREFIX=${placeholder "out"}"
