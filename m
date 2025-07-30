From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wahay: init at 0.2
Date: Wed, 30 Jul 2025 19:17:36 +0000
Message-ID: <429517.rc2243648804@nixpkgs.nixlore.dev>
In-Reply-To: <429517.rc2242174169@nixpkgs.nixlore.dev>
References: <429517@nixpkgs.nixlore.dev> <429517.rc2242174169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429517#discussion_r2243648804
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wahay/package.nix b/pkgs/by-name/wa/wahay/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  checkFlags = [
> +    "-skip=ConfigSuite.Test_CreateTempDir_createsTempFileInWahayDirectory"
> +  ];
> +
> +  doCheck = false;

I think I properly skipped at least one of the offending tests with my latest change, but now the checkPhase is failing with `getGoDirs: command not found`, which is perplexing
