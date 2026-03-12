From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] triangle: init at 1.6
Date: Thu, 12 Mar 2026 13:03:15 +0000
Message-ID: <497588.rc2924485135@nixpkgs.nixlore.dev>
In-Reply-To: <497588.r3936061171@nixpkgs.nixlore.dev>
References: <497588@nixpkgs.nixlore.dev> <497588.r3936061171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497588#discussion_r2924485135
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/triangle/package.nix b/pkgs/by-name/tr/triangle/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    cp $src/triangle.h $dev/include
> +  '';
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = finalAttrs.finalPackage;
> +    command = "triangle -h";
> +    version = finalAttrs.version;
> +  };

```suggestion
  # and add versionCheckHook to arguments on top of file
  nativeInstallCheckInputs = [ versionCheckHook ];
  doInstallCheck = true;
  versionCheckProgramArg = "-h";
```
Has the benefit of being unconditionally executed while building the package.
