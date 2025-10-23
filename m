From: "onnimonni" <onnimonni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duckdb: 1.3.2 -> 1.4.1; python3Packages.duckdb: 1.3.2 -> 1.4.1; python3Packages.{sqlglot,narwhals,frictionless}: fixes
Date: Thu, 23 Oct 2025 13:29:20 +0000
Message-ID: <444225.rc2455143287@nixpkgs.nixlore.dev>
In-Reply-To: <444225.rc2455049178@nixpkgs.nixlore.dev>
References: <444225@nixpkgs.nixlore.dev> <444225.rc2455049178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444225#discussion_r2455143287
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlfmt/default.nix b/pkgs/development/python-modules/sqlfmt/default.nix
> @@ -68,8 +68,14 @@ buildPythonPackage rec {
>    ++ lib.flatten (builtins.attrValues optional-dependencies);
>    versionCheckProgramArg = "--version";
>  
> +  preCheck = ''
> +    export PATH="$PATH:$out/bin";
> +  '';
> +

I see, thanks a lot for teaching me this 😊

I ran now these commands on my Macbook:
```
$ nix-shell -p nixpkgs-review
$ nixpkgs-review pr 444225 -P calibre -P unbook -P python3Packages.wacz -P py-wacz -P python3Packages.svgdigitizer -P skytemple
```

I have ability to simulate other platforms because I have the linux builder as well. Would that be useful?
