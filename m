From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] discord: refactor; add client mod tests
Date: Mon, 29 Sep 2025 06:03:56 +0000
Message-ID: <446990.rc2386797508@nixpkgs.nixlore.dev>
In-Reply-To: <446990.rc2386392472@nixpkgs.nixlore.dev>
References: <446990@nixpkgs.nixlore.dev> <446990.rc2386392472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446990#discussion_r2386797508
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
> @@ -1,69 +1,115 @@
> [...]
> -  version = versions.${branch};
> -  srcs = rec {
> +  variants = rec {
>      x86_64-linux = {
> -      stable = fetchurl {
> -        url = "https://stable.dl2.discordapp.net/apps/linux/${version}/discord-${version}.tar.gz";
> -        hash = "sha256-o4U6i223Agtbt1N9v0GO/Ivx68OQcX/N3mHXUX2gruA=";
> +      discord = rec {

Our update script can already handle these, but I agree that we could simplify this by using JSON
