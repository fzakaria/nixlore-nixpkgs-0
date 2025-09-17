From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thinkfan: 1.3.1 -> 2.0.0
Date: Wed, 17 Sep 2025 07:58:52 +0000
Message-ID: <441742.rc2354660460@nixpkgs.nixlore.dev>
In-Reply-To: <441742.patch.8101dc14557f@nixpkgs.nixlore.dev>
References: <441742@nixpkgs.nixlore.dev> <441742.patch.8101dc14557f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441742#discussion_r2354660460
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thinkfan/package.nix b/pkgs/by-name/th/thinkfan/package.nix
> @@ -3,40 +3,42 @@
> [...]
> -        --replace /usr/bin/sleep ${coreutils}/bin/sleep
> -    done
> +  postPatch = # fix hardcoded install path
> +  ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail "/etc" "$out/etc"
> +  ''
> +  # fix command paths in unit files

What's the deal with breaking comments out of the script?
