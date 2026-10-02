From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: 3.2.32 -> 3.2.34
Date: Fri, 02 Oct 2026 09:18:48 +0000
Message-ID: <564893.rc4164406118@nixpkgs.nixlore.dev>
In-Reply-To: <564893.rc4164204265@nixpkgs.nixlore.dev>
References: <564893@nixpkgs.nixlore.dev> <564893.rc4164204265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564893#discussion_r4164406118
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qq/qq/package.nix b/pkgs/by-name/qq/qq/package.nix
> @@ -31,12 +34,40 @@
> [...]
>  let
> -  sources = import ./sources.nix { inherit fetchurl; };
> +  fetchqq =
> +    {
> +      url,
> +      hash,
> +    }:
> +    runCommandLocal (baseNameOf url)

That's a good question and I suggest you ask yourself (or your agents) before adopting suggestions.  That being said, it could be preferable when the server is e.g. more easily accessible locally than from some remote builders.
