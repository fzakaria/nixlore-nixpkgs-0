From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/webhook: adopt, use socket activation, add hardening option
Date: Tue, 01 Dec 2026 17:15:13 +0000
Message-ID: <587339.rc4758006768@nixpkgs.nixlore.dev>
In-Reply-To: <587339.rc4726335785@nixpkgs.nixlore.dev>
References: <587339@nixpkgs.nixlore.dev> <587339.rc4726335785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587339#discussion_r4758006768
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
> @@ -45,11 +45,28 @@ in
> [...]
> +      The webhook service was changed to use systemd socket activation.
> +      The `ip` and `port` options were replaced by the `listenStream` option to configure the socket.
> +      Additionally the default was changed to listen on localhost only.
> +    '')
> +    (lib.mkRemovedOptionModule [ "services" "webhook" "openFirewall" ] ''
> +      The `openFirewall` option was removed.
> +      You should probably run this behind a reverse proxy anyway.
> +    '')

re-added
