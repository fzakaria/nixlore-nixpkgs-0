From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: add support for a dedicated RuntimeDirectory per instance
Date: Wed, 27 Aug 2025 21:13:54 +0000
Message-ID: <437667.rc2305310612@nixpkgs.nixlore.dev>
In-Reply-To: <437667.patch.b574e175e39b@nixpkgs.nixlore.dev>
References: <437667@nixpkgs.nixlore.dev> <437667.patch.b574e175e39b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437667#discussion_r2305310612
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

This now builds a list of runtime directories out of `BIND` and `METRICS_BIND` when their `_NETWORK` is `unix`.  
A sanity check is performed to ensure it's located inside `/run/anubis` to preserve the current location.  
Note that if `BIND=/run/anubis/my-instance-1/anubis.sock` and `METRICS_BIND=/run/anubis/foo/metrics.anubis.sock`, this will end up with `["anubis/my-instance-1" "anubis/foo"]`. This should totally work, I don't know if there are use cases for that, if not this could be prevented.
