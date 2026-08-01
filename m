From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udiskie: 2.6.2 -> 2.7.0
Date: Sat, 01 Aug 2026 13:16:43 +0000
Message-ID: <547865.rc3695679159@nixpkgs.nixlore.dev>
In-Reply-To: <547865.patch.a640f3c5fda3@nixpkgs.nixlore.dev>
References: <547865@nixpkgs.nixlore.dev> <547865.patch.a640f3c5fda3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547865#discussion_r3695679159
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udiskie/package.nix b/pkgs/by-name/ud/udiskie/package.nix
> @@ -84,9 +87,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
>    ];
>  
> -  passthru.tests.version = testers.testVersion {
> -    package = udiskie;
> -  };
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];

This is a python application, so shouldn't this be, like,


```diff
diff --git a/pkgs/by-name/ud/udiskie/package.nix b/pkgs/by-name/ud/udiskie/package.nix
index 053f5332b9ad..4ef048e0bc0e 100644
--- a/pkgs/by-name/ud/udiskie/package.nix
+++ b/pkgs/by-name/ud/udiskie/package.nix
@@ -83,11 +83,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';

-  nativeCheckInputs = with python3Packages; [
-    pytestCheckHook
-  ];
-
-  nativeInstallCheckInputs = [
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
     versionCheckHook
   ];
```
?
