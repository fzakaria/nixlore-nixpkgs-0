From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbom-tool: init at 4.1.0
Date: Sun, 24 Aug 2025 21:06:22 +0000
Message-ID: <434631.c3218377538@nixpkgs.nixlore.dev>
In-Reply-To: <434631@nixpkgs.nixlore.dev>
References: <434631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434631#issuecomment-3218377538
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**suggestion**: no need to symlink to a new simpler UNIX-like name.

I don't think symlinking to a new executable name is required since `meta.mainProgram` will point to the correct executable and the fact that the tool reports that "Microsoft.Sbom.Tool" is the name of the executable in "Usage" which may be confusing.
```shellsession
$ ./result/bin/sbom-tool
No action was specified

The Sbom tool generates a SBOM for any build artifact.

Usage - Microsoft.Sbom.Tool <action> -options

```
Reference diff:
``` diff
diff --git a/pkgs/by-name/sb/sbom-tool/package.nix b/pkgs/by-name/sb/sbom-tool/package.nix
index 2edb1b75854b..c19433077c01 100644
--- a/pkgs/by-name/sb/sbom-tool/package.nix
+++ b/pkgs/by-name/sb/sbom-tool/package.nix
@@ -35,11 +35,6 @@ buildDotnetModule rec {

   executables = [ "Microsoft.Sbom.Tool" ];

-  postFixup = ''
-    # Create a more user-friendly symlink
-    ln -s $out/bin/Microsoft.Sbom.Tool $out/bin/sbom-tool
-  '';
-
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = [ "--version" ];
@@ -54,6 +49,6 @@ buildDotnetModule rec {
     changelog = "https://github.com/microsoft/sbom-tool/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.jamiemagee ];
-    mainProgram = "sbom-tool";
+    mainProgram = "Microsoft.Sbom.Tool";
   };
 }

```
**suggestion**: use `"microsoft-sbom-tool"` as pname (also in `by-name`)

Since this is a Microsoft project, it would be beneficial to namespace this package with the `microsoft` prefix which also follows the executable name more closely.
