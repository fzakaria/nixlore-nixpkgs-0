From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] bonfire: init at 1.0.7-beta.4
Date: Fri, 21 Aug 2026 14:29:30 +0000
Message-ID: <550073.rc3831060422@nixpkgs.nixlore.dev>
In-Reply-To: <550073.patch.27c76dfbab8c@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev> <550073.patch.27c76dfbab8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073#discussion_r3831060422
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bonfire/package.nix b/pkgs/by-name/bo/bonfire/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +      lib
> +      ;
> +  };
> +  bonfire-app = extensions.ember;
> +in
> +(writeText "bonfire-${bonfire-app.version}" ''
> +  This package only exists to provide a location for an `updateScript`
> +  updating `src` just once before calling each extensions' `update.script`.

It seems awkward to me to create a stub package like this. Is this just because of the limitations of the by-name structure? Is this really more of a package set, and should be treated differently?
