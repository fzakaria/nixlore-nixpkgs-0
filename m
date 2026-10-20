From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/upki: change timer trigger
Date: Tue, 20 Oct 2026 21:56:00 +0000
Message-ID: <571447.rc4330762418@nixpkgs.nixlore.dev>
In-Reply-To: <571447.rc4330301774@nixpkgs.nixlore.dev>
References: <571447@nixpkgs.nixlore.dev> <571447.rc4330301774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571447#discussion_r4330762418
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

I think you may be right. Ubuntu was shipping this tmpfiles.d config, so I just mindlessly copied it. I'll test it in a VM and remove it if its not necessary.
