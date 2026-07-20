From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluffychat: 2.6.0 -> 2.8.0
Date: Mon, 20 Jul 2026 09:41:30 +0000
Message-ID: <543772.rc3613327488@nixpkgs.nixlore.dev>
In-Reply-To: <543772.patch.b9790dd548fc@nixpkgs.nixlore.dev>
References: <543772@nixpkgs.nixlore.dev> <543772.patch.b9790dd548fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543772#discussion_r3613327488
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

I would recommend to keep Wall especiallz in combination with Werror disabled as it might just break with the next compiler update.
