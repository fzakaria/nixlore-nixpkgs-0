From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.services.default: init
Date: Tue, 05 Aug 2025 19:32:03 +0000
Message-ID: <430490.rc2255161474@nixpkgs.nixlore.dev>
In-Reply-To: <430490.rc2254621123@nixpkgs.nixlore.dev>
References: <430490@nixpkgs.nixlore.dev> <430490.rc2254621123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430490#discussion_r2255161474
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/service.nix b/pkgs/development/interpreters/php/service.nix
> @@ -0,0 +1,182 @@
> [...]
> +        Restart = "always";
> +      };
> +    };
> +
> +  }
> +  // lib.optionalAttrs (options ? finit) {
> +
> +    finit.service = {

Systemd still takes priority. If the presence of, say, `finit` definitions makes systemd support worse somehow, it means that `finit` needs to catch up. If it doesn't have a test it can't break and you can drop that. If that's a problem, the original contributor should have added tests and listed themselves as co-maintainer for at least that part. Hint hint @aanderse ;)
This way everyone wins. You don't need to feel weighed down, and you may even get someone to help review your own PRs as well. The more maintainers the merrier.
