From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluffychat: 2.6.0 -> 2.8.0
Date: Thu, 23 Jul 2026 12:49:53 +0000
Message-ID: <543772.rc3638190378@nixpkgs.nixlore.dev>
In-Reply-To: <543772.rc3613327488@nixpkgs.nixlore.dev>
References: <543772@nixpkgs.nixlore.dev> <543772.rc3613327488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543772#discussion_r3638190378
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluffychat/package.nix b/pkgs/by-name/fl/fluffychat/package.nix
> @@ -121,24 +127,11 @@ flutter341.buildFlutterApplication (
> [...]
>      };
>  
> -    # Temporary fix for json deprecation error
> -    # https://github.com/juliansteenbakker/flutter_secure_storage/issues/965
> -    postPatch = ''
> -      substituteInPlace linux/CMakeLists.txt \
> -        --replace-fail \
> -        "PRIVATE -Wall -Werror" \

Yeah, we do not want to use upstreams Wall and Werror. That will likely break with the next compiler update. Those are developer options and create lots of churn on our end as we most of the time only skip the new warning anyhow.
