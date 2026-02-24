From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxp: fix build by relaxing libtmux dependency
Date: Tue, 24 Feb 2026 09:05:47 +0000
Message-ID: <493602.patch.54f69cd2fc42@nixpkgs.nixlore.dev>
In-Reply-To: <493602@nixpkgs.nixlore.dev>
References: <493602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493602/commits/54f69cd2fc42763f5f87e60a0e256c966c314282
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tm/tmuxp/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/tm/tmuxp/package.nix b/pkgs/by-name/tm/tmuxp/package.nix
index 3c6e682aea08..d908b7726549 100644
--- a/pkgs/by-name/tm/tmuxp/package.nix
+++ b/pkgs/by-name/tm/tmuxp/package.nix
@@ -15,6 +15,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-6Nc6JHNZM6OUgoOfpD4wCDUlLAb2kLBplm1IjuVG/q8=";
   };
 
+  pythonRelaxDeps = [
+    "libtmux"
+  ];
+
   build-system = with python3Packages; [
     hatchling
     shtab
