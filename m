From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: add support for a dedicated RuntimeDirectory per instance
Date: Thu, 28 Aug 2025 19:07:12 +0000
Message-ID: <437667.rc2308302918@nixpkgs.nixlore.dev>
In-Reply-To: <437667.rc2305318351@nixpkgs.nixlore.dev>
References: <437667@nixpkgs.nixlore.dev> <437667.rc2305318351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437667#discussion_r2308302918
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
> @@ -276,20 +293,7 @@ in
> [...]
> -                ]
> -              )
> -            then
> -              "anubis"
> -            else
> -              null;
> -
> +          RuntimeDirectory = settingsToRuntimeDirectory instance.settings;

Yep! I think it would be a good idea to do this check, maybe also check if they start with the same directory if `/run/anubis` and `/run/anubis/foo` interact weirdly. In that case, the defaults will error out with multiple instances; I think it might be a good opportunity to add a general assertion forbidding the use of the default `/run/anubis` at all, instructing users to migrate to separately named runtime directories, and saying that in 25.11 (26.04? depends) the default behavior will be changed to use named directories.
