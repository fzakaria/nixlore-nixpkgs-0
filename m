From: "alfarel" <alfarelcynthesis@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tauon: set phazor pipewire include paths
Date: Tue, 25 Aug 2026 19:29:09 +0000
Message-ID: <556498.patch.a55e34b627a8@nixpkgs.nixlore.dev>
In-Reply-To: <556498@nixpkgs.nixlore.dev>
References: <556498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556498/commits/a55e34b627a86055204bd609a5d8ab4e700a2aea
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Paths are specified in the pyproject.toml and depend on FHS structure.
The build succeeds without this patch, but will immediately crash on attempting to launch (at least with use-pipewire enabled).
---
 pkgs/by-name/ta/tauon/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix
index 82e9da517978..6be51d2985af 100644
--- a/pkgs/by-name/ta/tauon/package.nix
+++ b/pkgs/by-name/ta/tauon/package.nix
@@ -69,6 +69,10 @@ python3Packages.buildPythonApplication {
   postPatch = ''
     substituteInPlace src/tauon/t_modules/t_phazor.py \
       --replace-fail 'base_path = Path(pctl.install_directory).parent.parent / "build"' 'base_path = Path("${placeholder "out"}/${python3Packages.python.sitePackages}")'
+
+    substituteInPlace pyproject.toml \
+      --replace-fail '/usr/include/pipewire-0.3' '${pipewire.dev}/include/pipewire-0.3' \
+      --replace-fail '/usr/include/spa-0.2' '${pipewire.dev}/include/spa-0.2'
   '';
 
   pythonRemoveDeps = [
