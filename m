From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/upki: change timer trigger
Date: Tue, 20 Oct 2026 22:42:31 +0000
Message-ID: <571447.rc4331109589@nixpkgs.nixlore.dev>
In-Reply-To: <571447.rc4330301774@nixpkgs.nixlore.dev>
References: <571447@nixpkgs.nixlore.dev> <571447.rc4330301774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571447#discussion_r4331109589
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/upki.nix b/nixos/modules/programs/upki.nix
> @@ -51,6 +51,19 @@ in
>      };
>      users.groups.upki = { };
>  
> +    systemd.tmpfiles.settings."upki" = {
> +      "/var/cache/upki".d = {

I removed the `systemd.tmpfiles` config, and also removed `Persistent=true` from the timer config while I was at it (Ubuntu set it, but it doesn't do anything if OnCalendar= isn't set). This will mean `/var/cache/upki` is owned by root, but it still has `0755` permissions so it doesn't matter.
