From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ly: add kmscon support
Date: Mon, 21 Sep 2026 02:56:07 +0000
Message-ID: <565314.rc4058980803@nixpkgs.nixlore.dev>
In-Reply-To: <565314.patch.a8fbcbf47f91@nixpkgs.nixlore.dev>
References: <565314@nixpkgs.nixlore.dev> <565314.patch.a8fbcbf47f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565314#discussion_r4058980803
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
> @@ -60,11 +61,21 @@ let
> [...]
> +      "exec ${lyCommand}";
> +
>  in
>  {
>    options = {
>      services.displayManager.ly = {
>        enable = mkEnableOption "ly as the display manager";
> +      useKmscon = mkEnableOption "running Ly inside kmscon";

I suggest to add a default config from kmscon.enable.

There ought to be an assertion that only allow set useKmscon when kmscon is enabled if we can integrate them.
