From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] zotero: 7.0.30 -> 8.0.2, build from source
Date: Tue, 03 Feb 2026 11:45:27 +0000
Message-ID: <483099.rc2758670669@nixpkgs.nixlore.dev>
In-Reply-To: <483099.rc2746510231@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev> <483099.rc2746510231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099#discussion_r2758670669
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

It doesn't really make sense to have this code, even commented out, if we explicitly don't need some of the dependencies that are normally required. Therefore I commit the deletion.
