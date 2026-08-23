From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zvm: modernize
Date: Sun, 23 Aug 2026 16:54:43 +0000
Message-ID: <555797.patch.b44eff7b01ad@nixpkgs.nixlore.dev>
In-Reply-To: <555797@nixpkgs.nixlore.dev>
References: <555797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555797/commits/b44eff7b01ad8283050b4dd5860e5fb45bd7cda5
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/zv/zvm/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/zv/zvm/package.nix b/pkgs/by-name/zv/zvm/package.nix
index 0b6b5d84e00e..e8c950a7de57 100644
--- a/pkgs/by-name/zv/zvm/package.nix
+++ b/pkgs/by-name/zv/zvm/package.nix
@@ -10,6 +10,8 @@ buildGoModule (finalAttrs: {
   pname = "zvm";
   version = "0.8.27";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "tristanisham";
     repo = "zvm";
@@ -24,6 +26,10 @@ buildGoModule (finalAttrs: {
       --replace-fail 'VERSION = "v0.8.25"' 'VERSION = "v${finalAttrs.version}"'
   '';
 
+  ldflags = [
+    "-s"
+  ];
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
