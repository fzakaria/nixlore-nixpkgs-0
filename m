From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] zotero: 7.0.30 -> 8.0.2, build from source
Date: Fri, 30 Jan 2026 14:14:57 +0000
Message-ID: <483099.rc2746519406@nixpkgs.nixlore.dev>
In-Reply-To: <483099.rc2746510231@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev> <483099.rc2746510231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099#discussion_r2746519406
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
> @@ -1,30 +1,331 @@
> [...]
> +      sed -i "s|it(\"$test|it.skip(\"$test|" test/tests/*.js
> +    done
> +  '';
> +
> +  #preBuild = ''
> +  #  ./app/scripts/check_requirements
> +  #'';
> +

We shouldn't run it. That script complains about missing `which`, and I patched out the requirement for `git`. Also, it checks deployment programs that we absolutely don't need.
In sum, this is only useful for interactive view IMO.
