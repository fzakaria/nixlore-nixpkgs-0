From: "pathob" <pathob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elasticsearch: 7 -> 8
Date: Tue, 10 Nov 2026 14:46:32 +0000
Message-ID: <586141.rc4526294890@nixpkgs.nixlore.dev>
In-Reply-To: <586141.patch.14daae2c2acb@nixpkgs.nixlore.dev>
References: <586141@nixpkgs.nixlore.dev> <586141.patch.14daae2c2acb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586141#discussion_r4526294890
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/elasticsearch/plugins.nix b/pkgs/servers/search/elasticsearch/plugins.nix
> @@ -39,7 +47,7 @@ let
>        }
>      );
>  in
> -{
> +lib.flip removeAttrs (lib.optionals isEs8OrNewer (lib.attrNames removedIn8)) {

Implemented this way to keep the diff in this file small
