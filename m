From: "Sachin Sankar" <mail.sachinsankar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] basedpyright: add postInstall hook
Date: Sat, 21 Nov 2026 20:40:53 +0000
Message-ID: <591458.patch.eb4c4ddc7fa0@nixpkgs.nixlore.dev>
In-Reply-To: <591458@nixpkgs.nixlore.dev>
References: <591458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591458/commits/eb4c4ddc7fa05be29560fd2626812fc100c05284
X-GitHub-Login: sachin-sankar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fsevents needs to be copied to the package output on Darwin because of
native file watching.
basedpyright uses it as an optional and external dependency.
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
 
