From: "Videl" <Videl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] matrix-authentication-service: 0.17.1 -> 0.19.0
Date: Fri, 18 Jul 2025 10:41:18 +0000
Message-ID: <426203.c3089011321@nixpkgs.nixlore.dev>
In-Reply-To: <426203@nixpkgs.nixlore.dev>
References: <426203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426203#issuecomment-3089011321
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix could look like this:
```diff
diff --git a/pkgs/by-name/ma/matrix-authentication-service/package.nix b/pkgs/by-name/ma/matrix-authentication-service/package.nix
index b2c82cbf283c..e36c3ae3e1d6 100644
--- a/pkgs/by-name/ma/matrix-authentication-service/package.nix
+++ b/pkgs/by-name/ma/matrix-authentication-service/package.nix
@@ -86,6 +86,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
   
   nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
   passthru.updateScript = nix-update-script { };
```
