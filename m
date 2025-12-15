From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] guitarix: move to by-name and refactor
Date: Mon, 15 Dec 2025 04:38:15 +0000
Message-ID: <470920.rc2617906515@nixpkgs.nixlore.dev>
In-Reply-To: <470920.patch.d304fa415953@nixpkgs.nixlore.dev>
References: <470920@nixpkgs.nixlore.dev> <470920.patch.d304fa415953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470920#discussion_r2617906515
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guitarix/package.nix b/pkgs/by-name/gu/guitarix/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "guitarix";
> +  version = "0.47.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "brummer10";
> +    repo = "guitarix";
> +    rev = "V0.47.0";

https://nixos.org/manual/nixpkgs/unstable/#fetchfromgithub:
> If you need to fetch a tag however, you should prefer to use the tag parameter which achieves this in a safer way with less boilerplate.

```suggestion
    tag = "V${finalAttrs.version}";
```
