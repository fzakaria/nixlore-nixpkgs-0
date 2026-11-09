From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pkgConfigCheckHook: fix pkg-config propagation
Date: Mon, 09 Nov 2026 04:33:56 +0000
Message-ID: <585259.patch.fdfb87f37178@nixpkgs.nixlore.dev>
In-Reply-To: <585259@nixpkgs.nixlore.dev>
References: <585259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585259/commits/fdfb87f371785b405ac70bd0a0fcf12291f183b0
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/pk/pkgConfigCheckHook/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pk/pkgConfigCheckHook/package.nix b/pkgs/by-name/pk/pkgConfigCheckHook/package.nix
index bcc702baf8f5..859bf6c3edb3 100644
--- a/pkgs/by-name/pk/pkgConfigCheckHook/package.nix
+++ b/pkgs/by-name/pk/pkgConfigCheckHook/package.nix
@@ -9,7 +9,10 @@
 makeSetupHook {
   name = "pkg-config-check-hook";
 
-  propagatedNativeBuildInputs = [ buildPackages.pkg-config ];
+  # setupHooks go in nativeBuildInputs (or nativeInstallCheckInputs), so their
+  # propagatedBuildInputs go into the consumers' nativeBuildInputs
+  # see makeSetupHook docs
+  propagatedBuildInputs = [ buildPackages.pkg-config ];
 
   substitutions = {
     pkgconfig = lib.getExe buildPackages.pkg-config;
