From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] humanshell: init at 1.0.3
Date: Wed, 14 Jan 2026 17:11:23 +0000
Message-ID: <479987.rc2691321842@nixpkgs.nixlore.dev>
In-Reply-To: <479987.patch.d4a9b33e1101@nixpkgs.nixlore.dev>
References: <479987@nixpkgs.nixlore.dev> <479987.patch.d4a9b33e1101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479987#discussion_r2691321842
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/humanshell/package.nix b/pkgs/by-name/hu/humanshell/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    owner = "juanparati";
> +    repo = "humanshell";
> +    tag = finalAttrs.version;
> +    hash = "sha256-RoH9tXgefL4woXmKrXCX19O4iVWQvgi23r4UsG6ysFc=";
> +  };
> +
> +  cargoHash = "sha256-u2++3IgDg8xZHPDgfSODLwHvVRXsfiNKeL+E0fXpOI0=";
> +

can you add a versionCheckHook:
https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/versionCheckHook.section.md
?


```suggestion
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
```

also an updateScript:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates

```suggestion
+ passthru.updateScript = nix-update-script { };
```
