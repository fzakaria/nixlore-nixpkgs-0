From: "Nivayu" <nivalux@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sawfish: fix build
Date: Mon, 23 Feb 2026 17:04:38 +0000
Message-ID: <493393.patch.8ba5767ed61e@nixpkgs.nixlore.dev>
In-Reply-To: <493393@nixpkgs.nixlore.dev>
References: <493393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493393/commits/8ba5767ed61eca2439112309612e2e79f0a3c660
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sawfish/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sa/sawfish/package.nix b/pkgs/by-name/sa/sawfish/package.nix
index 677a28140ec8..8aea5efda288 100644
--- a/pkgs/by-name/sa/sawfish/package.nix
+++ b/pkgs/by-name/sa/sawfish/package.nix
@@ -77,6 +77,10 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
+  # fixes:
+  # sawfish.h:52:13: error: 'bool' cannot be defined via 'typedef'
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
