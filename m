From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vellum: init at 0.6.0, nixos/vellum: init module
Date: Fri, 21 Aug 2026 17:46:57 +0000
Message-ID: <552415.rc3832433607@nixpkgs.nixlore.dev>
In-Reply-To: <552415.patch.256268f3fb92@nixpkgs.nixlore.dev>
References: <552415@nixpkgs.nixlore.dev> <552415.patch.256268f3fb92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552415#discussion_r3832433607
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vellum/package.nix b/pkgs/by-name/ve/vellum/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    wrapProgram $out/bin/vellum \
> +      --prefix LD_LIBRARY_PATH : ${
> +        lib.makeLibraryPath [
> +          libGL
> +          vulkan-loader
> +        ]
> +      }
> +  '';

```suggestion
  '';
  
  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];
```
