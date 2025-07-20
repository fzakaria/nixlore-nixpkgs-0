From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-papirus-folders: 0-unstable-2023-08-02 -> 0-unstable-2024-08-06
Date: Sun, 20 Jul 2025 18:54:46 +0000
Message-ID: <426978.rc2217917934@nixpkgs.nixlore.dev>
In-Reply-To: <426978.patch.e06e3d5d137b@nixpkgs.nixlore.dev>
References: <426978@nixpkgs.nixlore.dev> <426978.patch.e06e3d5d137b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426978#discussion_r2217917934
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catppuccin-papirus-folders/package.nix b/pkgs/by-name/ca/catppuccin-papirus-folders/package.nix
> @@ -31,27 +33,43 @@ let
> [...]
>    pname = "catppuccin-papirus-folders";
> +
> +  # Note(sewer56):
> +  # Fetch the papirus-folders script from upstream
> +  # Per instructions in the papirus-folders project.
> +  # We fetch specific latest tested commit to ensure reproducibility.
> +  papirus-folders-script = fetchurl {
> +    url = "https://raw.githubusercontent.com/PapirusDevelopmentTeam/papirus-folders/0f838ee5679229e3a3e97e3b333c222c9e9615b4/papirus-folders";

To make it easier to update, we could define a `rev` binding in the `let in` block:

```nix
papirus-folders-rev = "0f838ee5679229e3a3e97e3b333c222c9e9615b4";
papirus-folders-script = fetchurl {
  url = "https://raw.githubusercontent.com/PapirusDevelopmentTeam/papirus-folders/${papirus-folders-rev}/papirus-folders";
```
