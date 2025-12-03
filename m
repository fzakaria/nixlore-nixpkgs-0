From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ollama: remove `acceleration` option in favor of setting `package`
Date: Wed, 03 Dec 2025 11:04:36 +0000
Message-ID: <466004.rc2584667576@nixpkgs.nixlore.dev>
In-Reply-To: <466004.rc2572293433@nixpkgs.nixlore.dev>
References: <466004@nixpkgs.nixlore.dev> <466004.rc2572293433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466004#discussion_r2584667576
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -8,7 +8,7 @@ let
>    inherit (lib) literalExpression types;
>  
>    cfg = config.services.ollama;
> -  ollamaPackage = cfg.package.override { inherit (cfg) acceleration; };
> +  ollama = lib.getExe cfg.package;

I have the feeling that `ollama` is only used once, and therefore I would inline 

```
          ExecStart = "${ollama} serve";
```

to

```
          ExecStart = "${lib.getExe cfg.package} serve";
```

But if you prefer not to, it's fine as well, I'm not attached either.
