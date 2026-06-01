From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentofu-mcp-server: init at 1.0.0
Date: Mon, 01 Jun 2026 16:17:46 +0000
Message-ID: <524062.rc3335592389@nixpkgs.nixlore.dev>
In-Reply-To: <524062.patch.d0a6e1a3fc69@nixpkgs.nixlore.dev>
References: <524062@nixpkgs.nixlore.dev> <524062.patch.d0a6e1a3fc69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524062#discussion_r3335592389
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentofu-mcp-server/package.nix b/pkgs/by-name/op/opentofu-mcp-server/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    mkdir -p $out/lib/opentofu-mcp-server
> +    cp -r dist node_modules $out/lib/opentofu-mcp-server/
> +    mkdir -p $out/bin
> +    makeWrapper ${nodejs}/bin/node $out/bin/opentofu-mcp-server \
> +      --add-flags "$out/lib/opentofu-mcp-server/dist/local.js"
> +    runHook postInstall
> +  '';
> +

```suggestion
doInstallCheck = true;
nativeInstallCheckInputs = [ versionCheckHook ];
```
Some basic checks would be nice. Just don't forget to add versionCheckHook as an input
