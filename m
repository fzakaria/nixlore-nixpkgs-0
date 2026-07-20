From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kalamine: add setup hook and helper functions
Date: Mon, 20 Jul 2026 14:28:17 +0000
Message-ID: <542443.rc3615033756@nixpkgs.nixlore.dev>
In-Reply-To: <542443.patch.835a38402866@nixpkgs.nixlore.dev>
References: <542443@nixpkgs.nixlore.dev> <542443.patch.835a38402866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542443#discussion_r3615033756
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kalamine/setup-hook.sh b/pkgs/by-name/ka/kalamine/setup-hook.sh
> @@ -0,0 +1,37 @@
> [...]
> +  if [ -z "${buildPhase-}" ]; then
> +    buildPhase=kalamineBuildPhase
> +  fi
> +
> +  if [ -z "${installPhase-}" ]; then
> +    installPhase=kalamineInstallPhase
> +  fi
> +fi

It is generally good to separate out the phases from the logic of the hook. What I mean by that is basically to have two function for each stdenv phase. One that is the actual logic, then another that adds the `{pre, post}{Build, Install}` hook calls. 

The allows for users to disable each hook, and then use them outside of the standard phases. This is very useful in situations where there are multiple project that must be compiled in one repo.
