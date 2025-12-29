From: "savedra1" <savedra1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipse: v1.1.0 -> v1.2.0
Date: Mon, 29 Dec 2025 11:00:40 +0000
Message-ID: <474401.rc2650723271@nixpkgs.nixlore.dev>
In-Reply-To: <474401.rc2649797220@nixpkgs.nixlore.dev>
References: <474401@nixpkgs.nixlore.dev> <474401.rc2649797220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474401#discussion_r2650723271
X-GitHub-Login: savedra1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clipse/package.nix b/pkgs/by-name/cl/clipse/package.nix
> @@ -2,26 +2,77 @@
> [...]
> +    else if enableDarwin then
> +      "${pname}-darwin"
> +    else
> +      pname;
> +in
> +
> +lib.trivial.throwIfNot (lib.all (x: x.assertion) assertions)
> +  (lib.concatMapStringsSep "\n" (x: x.message) (lib.filter (x: !x.assertion) assertions))

And this too
