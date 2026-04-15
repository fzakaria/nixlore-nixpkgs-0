From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interstellar: 0.11.1 -> 0.11.2
Date: Wed, 15 Apr 2026 12:20:53 +0000
Message-ID: <508181.rc3086371961@nixpkgs.nixlore.dev>
In-Reply-To: <508181.patch.c9cf1d2cd5ae@nixpkgs.nixlore.dev>
References: <508181@nixpkgs.nixlore.dev> <508181.patch.c9cf1d2cd5ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508181#discussion_r3086371961
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/interstellar/package.nix b/pkgs/by-name/in/interstellar/package.nix
> @@ -13,25 +14,40 @@
> [...]
> +        }" \
> +        --replace-fail "@messages.raw.json@" "${
> +          fetchurl {
> +            url = "https://raw.githubusercontent.com/milesj/emojibase/a5fc630a91ca42cddf3f4a66492965600fd3bce8/packages/data/en/messages.raw.json";
> +            hash = "sha256-ZQWXZJ5jXxDNQHaOAsxApAt6oanvaEwZ6VXbDA0YeMs=";
> +          }
> +        }"
> +    sed -i 's/const Color.from(alpha: 1, red: 1, green: 1, blue: 1).value32bit/0xFFFFFFFF/g; s/const Color.from(alpha: 1, red: 0, green: 0, blue: 0).value32bit/0xFF000000/g' lib/src/controller/database/database.dart

Please use substituteInPlace
