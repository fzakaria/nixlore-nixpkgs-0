From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: 0.11.1 -> 0.11.4
Date: Mon, 22 Jun 2026 18:35:04 +0000
Message-ID: <529982.rc3454608059@nixpkgs.nixlore.dev>
In-Reply-To: <529982.rc3393607098@nixpkgs.nixlore.dev>
References: <529982@nixpkgs.nixlore.dev> <529982.rc3393607098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529982#discussion_r3454608059
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
> @@ -44,13 +44,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    pnpmRoot = "../..";
>    pnpmDeps = fetchPnpmDeps {
>      inherit (finalAttrs) pname version src;
> -    pnpm = pnpm_10;
> +    pnpm = pnpm_11;
>      fetcherVersion = 3;
> -    hash = "sha256-AnCxGeYaA5pY3tXA8e03fAXvU/mj4mBP0ZA3MUkodNo=";
> +    hash = "sha256-K6KQfXKBopTFJ4LKbFYSe0wVtwWkkhj40nMzYosBeGw=";

> could be a temporary (p)npm issue server, or it could be triggered by your geolocation. The hash resolves on my end

From what I can see, the default pnpm timeout is not enough for `readest`'s deps on slow connections, so one workaround would be to increase it as I've done here: https://github.com/NixOS/nixpkgs/pull/534337
