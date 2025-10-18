From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wifitui : init at 0.7.1
Date: Sat, 18 Oct 2025 22:48:55 +0000
Message-ID: <452665.rc2442659438@nixpkgs.nixlore.dev>
In-Reply-To: <452665.patch.239f5cedfc74@nixpkgs.nixlore.dev>
References: <452665@nixpkgs.nixlore.dev> <452665.patch.239f5cedfc74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452665#discussion_r2442659438
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wifitui/package.nix b/pkgs/by-name/wi/wifitui/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +}: buildGoModule rec {
> +  pname = "wifitui";
> +  version = "unstable";
> +
> +  src = fetchFromGitHub {
> +    owner = "greedoftheendless";
> +    repo = "wifitui-nix";
> +    rev = "main";

This is not reproducible, as main is going to receive many updates 😅
In nixpkgs, we are basing things on tag whenever possible (or fixed commits otherwise):
 
```suggestion
    tag = "v${version}";
```
