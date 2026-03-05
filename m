From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-cloudformation-languageserver: init at 1.12.0
Date: Thu, 05 Mar 2026 20:37:11 +0000
Message-ID: <489310.rc2892183614@nixpkgs.nixlore.dev>
In-Reply-To: <489310.patch.2ada621d7df7@nixpkgs.nixlore.dev>
References: <489310@nixpkgs.nixlore.dev> <489310.patch.2ada621d7df7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489310#discussion_r2892183614
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-cloudformation-languageserver/package.nix b/pkgs/by-name/aw/aws-cloudformation-languageserver/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/lib/${finalAttrs.pname}
> +    cp -r . $out/lib/${finalAttrs.pname}/
> +
> +    mkdir -p $out/bin
> +    makeWrapper ${nodejs}/bin/node $out/bin/cfn-lsp-server \
> +      --add-flags "$out/lib/${finalAttrs.pname}/cfn-lsp-server-standalone.js"

```suggestion
      --add-flags "$out/lib/aws-cloudformation-languageserver/cfn-lsp-server-standalone.js"
```
