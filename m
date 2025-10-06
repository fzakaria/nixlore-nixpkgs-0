From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic-greeter: add cosmic-randr to PATH; nixos/cosmic-greeter: install cosmic-comp by default
Date: Mon, 06 Oct 2025 17:20:49 +0000
Message-ID: <448844.rc2407563124@nixpkgs.nixlore.dev>
In-Reply-To: <448844.patch.08e84f651286@nixpkgs.nixlore.dev>
References: <448844@nixpkgs.nixlore.dev> <448844.patch.08e84f651286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448844#discussion_r2407563124
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/cosmic-greeter.nix b/nixos/modules/services/display-managers/cosmic-greeter.nix
> @@ -50,14 +52,21 @@ in
> [...]
>      users.groups.cosmic-greeter = { };
>      users.users.cosmic-greeter = {
>        description = "COSMIC login greeter user";
>        isSystemUser = true;
>        home = "/var/lib/cosmic-greeter";
> -      createHome = true;
> +      homeMode = "0750";
> +      createHome = false;

Have you tested to make sure this does still work with `/var/lib/cosmic-greeter` removed? It's not empty on my machine; the `.cache`, `.config`, and `.local` folders are there, with the cache populated, `.config` containing actual configuration, and `.local` containing... something, it seems possibly important
