From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Thu, 11 Dec 2025 09:09:54 +0000
Message-ID: <453904.rc2609775530@nixpkgs.nixlore.dev>
In-Reply-To: <453904.rc2609124053@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev> <453904.rc2609124053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#discussion_r2609775530
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/deno/fetch-deno-deps/default.nix b/pkgs/build-support/deno/fetch-deno-deps/default.nix
> @@ -0,0 +1,257 @@
> [...]
> +      "argNamesForFodInvalidation"
> +    ];
> +    extendDrvArgs =
> +      finalAttrs:
> +      {
> +        transformedDenoLock,
> +        denoLock,
> +        hash,

When you look below, you can see that I am not directly exposing the function to the user, but wrapping it again. The wrapper uses `lib.fakeHash` as a default value.
