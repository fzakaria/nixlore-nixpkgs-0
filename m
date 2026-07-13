From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: afew: pkg_resource not found at run time
Date: Mon, 13 Jul 2026 21:37:43 +0000
Message-ID: <541332.c4962929561@nixpkgs.nixlore.dev>
In-Reply-To: <541332@nixpkgs.nixlore.dev>
References: <541332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541332#issuecomment-4962929561
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt I just saw that you did introduce setuptools_80 in nativeBuildInputs but not in propagetedBuildInputs in 7b235832bc299.  Was that intentional?  Did you test the executable?


This small patch fixes `afew --help`, I did not test further yet:
~~~diff 
diff --git a/pkgs/by-name/af/afew/package.nix b/pkgs/by-name/af/afew/package.nix
index d5aa04249411..140085a25261 100644
--- a/pkgs/by-name/af/afew/package.nix
+++ b/pkgs/by-name/af/afew/package.nix
@@ -32,7 +32,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     chardet
     dkimpy
     notmuch
-    setuptools
+    setuptools_80
   ];

   nativeCheckInputs = [
~~~
