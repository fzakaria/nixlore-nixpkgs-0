From: "Sachin Sankar" <mail.sachinsankar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] basedpyright: add postInstall hook
Date: Wed, 25 Nov 2026 01:11:43 +0000
Message-ID: <592769.patch.dc42324ddf98@nixpkgs.nixlore.dev>
In-Reply-To: <592769@nixpkgs.nixlore.dev>
References: <592769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592769/commits/dc42324ddf9827ba37147c6be30be016e4ec3b29
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fsevents needs to be copied to the package output on Darwin because of
native file watching.
basedpyright uses it as an optional and external dependency.

(cherry picked from commit eb4c4ddc7fa05be29560fd2626812fc100c05284)
---
 pkgs/by-name/ba/basedpyright/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ba/basedpyright/package.nix b/pkgs/by-name/ba/basedpyright/package.nix
index 67450e5e73f9..8d4bfea7ec24 100644
--- a/pkgs/by-name/ba/basedpyright/package.nix
+++ b/pkgs/by-name/ba/basedpyright/package.nix
@@ -91,6 +91,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/lib/node_modules/basedpyright/node_modules
+    cp -rL packages/pyright/node_modules/fsevents $out/lib/node_modules/basedpyright/node_modules/
+  '';
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
