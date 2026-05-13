From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lemurs: add missing xsetup.sh script
Date: Wed, 13 May 2026 20:53:49 +0000
Message-ID: <519912.patch.93e32439d013@nixpkgs.nixlore.dev>
In-Reply-To: <519912@nixpkgs.nixlore.dev>
References: <519912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519912/commits/93e32439d0132dab3ad08ea1cc0769acc9426259
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lemurs/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/le/lemurs/package.nix b/pkgs/by-name/le/lemurs/package.nix
index c0bdeb48b0e1..aecef0a5ad67 100644
--- a/pkgs/by-name/le/lemurs/package.nix
+++ b/pkgs/by-name/le/lemurs/package.nix
@@ -27,6 +27,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     systemdMinimal
   ];
 
+  postInstall = ''
+    install -Dm0755 extra/xsetup.sh "$out/etc/xsetup.sh"
+  '';
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
