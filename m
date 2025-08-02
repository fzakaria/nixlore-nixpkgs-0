From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdwatch: init at 0.1.11
Date: Sat, 02 Aug 2025 17:01:41 +0000
Message-ID: <430406.rc2249323414@nixpkgs.nixlore.dev>
In-Reply-To: <430406.patch.26bde9126b41@nixpkgs.nixlore.dev>
References: <430406@nixpkgs.nixlore.dev> <430406.patch.26bde9126b41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430406#discussion_r2249323414
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdwatch/package.nix b/pkgs/by-name/md/mdwatch/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    hash = "sha256-v+QsSPknUAFk+GC8D0wtA8VTcCWeb8DX6inL6WNl8gQ=";
> +  };
> +
> +  cargoHash = "sha256-4Xvi5DxlqxfwnIa00Dr7tRzYa8/52BH/SODiNenlFDg=";
> +
> +  updateScript = nix-update-script { };
> +
> +  passthru.tests.version = testers.testVersion { package = mdwatch; };

versionCheckHook is preferred because it causes the build to fail if it fails whereas testVersion failing often gets missed. 
```suggestion
  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];
```
