From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lenovo-legion: use unstable update script; fix version
Date: Thu, 16 Oct 2025 06:41:02 +0000
Message-ID: <452491.patch.2b2672951f42@nixpkgs.nixlore.dev>
In-Reply-To: <452491@nixpkgs.nixlore.dev>
References: <452491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452491/commits/2b2672951f423ec073cc04fc64f40d4000d49b9d
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the time of writing this, the `0.0.21` tag does not exist, upstream.

Closes: https://github.com/NixOS/nixpkgs/pull/450601
---
 pkgs/os-specific/linux/lenovo-legion/app.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/lenovo-legion/app.nix b/pkgs/os-specific/linux/lenovo-legion/app.nix
index afc1e5c3760e..652d4ea29d88 100644
--- a/pkgs/os-specific/linux/lenovo-legion/app.nix
+++ b/pkgs/os-specific/linux/lenovo-legion/app.nix
@@ -4,11 +4,12 @@
   xorg,
   wrapQtAppsHook,
   python3,
+  nix-update-script,
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "lenovo-legion-app";
-  version = "0.0.21-unstable-2025-07-11";
+  version = "0.0.20-unstable-2025-07-11";
   format = "setuptools";
 
   src = fetchFromGitHub {
@@ -52,6 +53,8 @@ python3.pkgs.buildPythonApplication rec {
     makeWrapperArgs+=("''${qtWrapperArgs[@]}")
   '';
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
   meta = {
     description = "Utility to control Lenovo Legion laptop";
     homepage = "https://github.com/johnfanv2/LenovoLegionLinux";
