From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/upki: change timer trigger
Date: Tue, 20 Oct 2026 21:04:35 +0000
Message-ID: <571447.rc4330301774@nixpkgs.nixlore.dev>
In-Reply-To: <571447.patch.63548f4a43b3@nixpkgs.nixlore.dev>
References: <571447@nixpkgs.nixlore.dev> <571447.patch.63548f4a43b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571447#discussion_r4330301774
X-GitHub-Login: RossSmyth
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

Doesn't systemd handle this as part of `CacheDirectory`?
