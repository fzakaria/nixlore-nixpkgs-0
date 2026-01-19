From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torch-bin: make disabled more robust
Date: Mon, 19 Jan 2026 17:13:33 +0000
Message-ID: <481697.patch.f32b6fe47a4f@nixpkgs.nixlore.dev>
In-Reply-To: <481697@nixpkgs.nixlore.dev>
References: <481697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481697/commits/f32b6fe47a4f7a4f8954c715883103ecef71b8c2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch/bin/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/torch/bin/default.nix b/pkgs/development/python-modules/torch/bin/default.nix
index c395192d0b30..3e6ae61234aa 100644
--- a/pkgs/development/python-modules/torch/bin/default.nix
+++ b/pkgs/development/python-modules/torch/bin/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   python,
   buildPythonPackage,
-  pythonAtLeast,
+  isPyPy,
   fetchurl,
 
   # nativeBuildInputs
@@ -44,7 +44,8 @@ buildPythonPackage {
 
   format = "wheel";
 
-  disabled = pythonAtLeast "3.15";
+  # determine supported interpreters by the ones we have x86_64-linux wheels for
+  disabled = isPyPy || !(srcs ? "x86_64-linux-${pyVerNoDot}");
 
   src = fetchurl srcs."${stdenv.system}-${pyVerNoDot}" or unsupported;
 
