From: "malikwirin" <malikwirin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] selfci: init at 0-unstable-2026-01-17
Date: Fri, 13 Feb 2026 16:15:22 +0000
Message-ID: <481172.rc2804988774@nixpkgs.nixlore.dev>
In-Reply-To: <481172.rc2702035458@nixpkgs.nixlore.dev>
References: <481172@nixpkgs.nixlore.dev> <481172.rc2702035458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481172#discussion_r2804988774
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/selfci/package.nix b/pkgs/by-name/se/selfci/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "selfci";
> +  version = "0-unstable-2026-01-17";
> +
> +  src = fetchgit {
> +    url = "https://radicle.dpc.pw/z2tDzYbAXxTQEKTGFVwiJPajkbeDU.git";

The solution would be to have a `fetchFromRadicle` function that uses the node configured in your Nix config. This would be analog to a `fetchFromIpfs` function.

I also believe we need an issue to track the subject of content addressing vs location addressing with Nix fetchers
