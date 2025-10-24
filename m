From: "lenianiva" <lenianiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Fri, 24 Oct 2025 03:58:08 +0000
Message-ID: <440052.rc2458709697@nixpkgs.nixlore.dev>
In-Reply-To: <440052.rc2456995392@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.rc2456995392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2458709697
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/concourse/elm-srcs.nix b/pkgs/by-name/co/concourse/elm-srcs.nix
> @@ -0,0 +1,157 @@
> [...]
> +    version = "1.0.3";
> +  };
> +
> +  "elm-community/graph" = {
> +    sha256 = "1rwsq2126q0rb4vmy95ajxfm3m063d6lw0p90d510nzcrbm9bxbc";
> +    version = "6.0.0";
> +  };
> +

I'll delete all the newlines, but we cannot replace `sha256` with SRI hashes. This is because the `elm-srcs.nix` file feeds into
```nix
    postConfigure = elmPackages.fetchElmDeps {
      elmPackages = import ./elm-srcs.nix;
      elmVersion = elmPackages.elm.version;
      registryDat = ./registry.dat;
    };
```
and `makeDotElm.nix` explicitly requests a `sha256` field.
