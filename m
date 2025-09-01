From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: add support for a dedicated RuntimeDirectory per instance
Date: Mon, 01 Sep 2025 07:38:05 +0000
Message-ID: <437667.rc2313136536@nixpkgs.nixlore.dev>
In-Reply-To: <437667.rc2305318351@nixpkgs.nixlore.dev>
References: <437667@nixpkgs.nixlore.dev> <437667.rc2305318351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437667#discussion_r2313136536
X-GitHub-Login: corps-fini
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

In the end I came up with this approach : https://github.com/NixOS/nixpkgs/pull/437667#discussion_r2313132679. This is much simpler and we don't have to care about inferring from weird paths like `/run/anubis/foo/bar/baz/anubis.sock`.
