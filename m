From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] discord: refactor; add client mod tests
Date: Sun, 28 Sep 2025 22:31:55 +0000
Message-ID: <446990.rc2386392472@nixpkgs.nixlore.dev>
In-Reply-To: <446990.patch.9e846ebd3a16@nixpkgs.nixlore.dev>
References: <446990@nixpkgs.nixlore.dev> <446990.patch.9e846ebd3a16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446990#discussion_r2386392472
X-GitHub-Login: RossSmyth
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

Most other packages would put these in a json file or something so that a script can update it
