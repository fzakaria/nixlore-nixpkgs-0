From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.9.0 -> 2026.10.0
Date: Wed, 01 Jul 2026 18:37:32 +0000
Message-ID: <511890.rc3508281967@nixpkgs.nixlore.dev>
In-Reply-To: <511890.rc3507114093@nixpkgs.nixlore.dev>
References: <511890@nixpkgs.nixlore.dev> <511890.rc3507114093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511890#discussion_r3508281967
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -123,6 +124,11 @@ let
>        version = "v8.3.3.23+5";
>        hash = "sha256-+53jzvmGltD1yjXAimLl8zL1V4YDc1qF1PUFSeyiUm8=";
>      }
> +    {

Not really: from what I was told, older versions are used whenever one opens a document that had last been edited with and older version.
(e.g., a file you edited with an older version that only had v7 and didn't open until after you update will get converted to the latest version, but you need the v7 code for this conversion)

For nixos, when the cryptpad package has been added the v7 version was current so by default we're only building v7+ to make the package smaller, but someone migrating away from something else might need older versions, and since we don't know what files were opened or not (and there's no way to "convert all the files" given the encrypted nature of cryptpad) then we'll pretty much always have to carry forward the old versions.

I suppose that at some point we might warn users and tell them "open all the files you have before upgrading or else you won't be able to open them again without going through hoops", but at this point this is only the 3rd version installed so I feel this is too early for that
