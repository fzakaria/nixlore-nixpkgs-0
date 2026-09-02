From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Wed, 02 Sep 2026 02:42:14 +0000
Message-ID: <557896.rc3910242124@nixpkgs.nixlore.dev>
In-Reply-To: <557896.rc3899767929@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.rc3899767929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3910242124
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/fe/fetchSwiftPMDeps/package.nix b/pkgs/development/compilers/swift/by-name/fe/fetchSwiftPMDeps/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +                 version: 2
> +             }
> +          ' < "$resolved" > "$stagingResolved"
> +        else
> +          cp "$resolved" "$stagingResolved"
> +        fi
> +
> +        if [ -n "$(jq --raw-output '.pins[] | select(.kind != "remoteSourceControl")' < "$resolved")" ]; then

It should be `$stagingResolved`.
