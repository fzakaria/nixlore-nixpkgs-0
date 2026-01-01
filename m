From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] direnv: remove fish vendor_conf.d from output
Date: Thu, 01 Jan 2026 19:12:08 +0000
Message-ID: <475992.patch.ebe68acdac53@nixpkgs.nixlore.dev>
In-Reply-To: <475992@nixpkgs.nixlore.dev>
References: <475992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475992/commits/ebe68acdac531f625311389703e7716c9919dc80
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As this is causing more problems that it solves, and is also
inconsistent with other shells, remove share/fish/vendor_conf.d, in
order to allow fully declarative configuration of the shell integration
in NixOS as well as other contexts like Home Manager.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/di/direnv/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/di/direnv/package.nix b/pkgs/by-name/di/direnv/package.nix
index 255b2b1f3d77..cdecb982af97 100644
--- a/pkgs/by-name/di/direnv/package.nix
+++ b/pkgs/by-name/di/direnv/package.nix
@@ -48,6 +48,10 @@ buildGoModule rec {
     runHook postCheck
   '';
 
+  postInstall = ''
+    rm -rf "$out/share/fish"
+  '';
+
   meta = {
     description = "Shell extension that manages your environment";
     longDescription = ''
