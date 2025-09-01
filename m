From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: add support for a dedicated RuntimeDirectory per instance
Date: Mon, 01 Sep 2025 13:01:21 +0000
Message-ID: <437667.rc2313903246@nixpkgs.nixlore.dev>
In-Reply-To: <437667.rc2313132679@nixpkgs.nixlore.dev>
References: <437667@nixpkgs.nixlore.dev> <437667.rc2313132679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437667#discussion_r2313903246
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
> @@ -277,19 +314,15 @@ in
> [...]
> -              null;
> -
> +              # `dedicatedRuntimeDirectory = false`: only one instance is configured with unix sockets, /run/anubis may still be used.
> +              # `anubis` will be deprecated eventually.
> +              [
> +                "anubis/${instanceName name}"
> +                "anubis"
> +              ];

Neat! Very nice!
