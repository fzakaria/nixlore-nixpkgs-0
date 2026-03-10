From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocqPackages.stdpp: init at 1.13.0
Date: Tue, 10 Mar 2026 07:53:26 +0000
Message-ID: <498212.rc2909978151@nixpkgs.nixlore.dev>
In-Reply-To: <498212.patch.18f99b11614c@nixpkgs.nixlore.dev>
References: <498212@nixpkgs.nixlore.dev> <498212.patch.18f99b11614c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498212#discussion_r2909978151
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/iris/default.nix b/pkgs/development/coq-modules/iris/default.nix
> @@ -6,50 +6,60 @@
> [...]
> +    };
>    };
> -}
> +in
> +# this is just a wrapper for rocqPackages.iris for Rocq >= 9.0
> +if coq.rocqPackages ? iris then
> +  coq.rocqPackages.iris.override {
> +    inherit version;

```suggestion
    inherit version stdpp;
```
