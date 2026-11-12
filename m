From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.marimo: fix build with uv-build 0.13
Date: Thu, 12 Nov 2026 00:47:35 +0000
Message-ID: <586978.patch.f353f3655b34@nixpkgs.nixlore.dev>
In-Reply-To: <586978@nixpkgs.nixlore.dev>
References: <586978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586978/commits/f353f3655b340a1ee8a3092e4e6ea7104c8e931d
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cause: the package pins its build backend to a uv_build range that excludes the 0.13 series now in nixpkgs (uv_build<0.13.0), so the build fails the build-system dependency check.

Fix: drop the upper bound in `pyproject.toml`.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/development/python-modules/marimo/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/marimo/default.nix b/pkgs/development/python-modules/marimo/default.nix
index 521e8afd6d03..216997cb32a6 100644
--- a/pkgs/development/python-modules/marimo/default.nix
+++ b/pkgs/development/python-modules/marimo/default.nix
@@ -41,6 +41,11 @@ buildPythonPackage rec {
     hash = "sha256-k02yzrbCuMmuNRSnoi5rIuz1T6vqC2E4rtGYD48VNv8=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'uv_build>=0.8.3,<0.13.0' 'uv_build>=0.8.3'
+  '';
+
   build-system = [ uv-build ];
 
   pythonRelaxDeps = [ "jedi" ];
