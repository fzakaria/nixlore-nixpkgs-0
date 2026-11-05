From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.ppx_windtrap: init at 0.1.0; ocamlPackages.{matrix,mosaic,toffee}: init at 0.1.0; ocamlPackages.k7: init at 0.9.0; ocamlPackages.{console,console-eio}: init at 0.9.0
Date: Thu, 05 Nov 2026 16:30:42 +0000
Message-ID: <583240.rc4483101040@nixpkgs.nixlore.dev>
In-Reply-To: <583240.rc4482731764@nixpkgs.nixlore.dev>
References: <583240@nixpkgs.nixlore.dev> <583240.rc4482731764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583240#discussion_r4483101040
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/console/default.nix b/pkgs/development/ocaml-modules/console/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    url = "https://github.com/samoht/ocaml-console/releases/download/${finalAttrs.version}/console-${finalAttrs.version}.tbz";
> +    hash = "sha256-6gABaGs48TAXGMSsipeT1/o1sHYq0v0GLnSgPMbFgQM=";
> +  };
> +
> +  minimalOCamlVersion = "5.4";
> +
> +  # 2 copies of logs
> +  dontDetectOcamlConflicts = true;

I think it’s when I added mdx. You can get collisions if say your package turns off some flags, but mdx turns them on… then both variations get propagated
