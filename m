From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/56] nixos/fluxer: init module
Date: Tue, 20 Oct 2026 15:16:44 +0000
Message-ID: <574069.rc4326691217@nixpkgs.nixlore.dev>
In-Reply-To: <574069.patch.6c7f2ba5d373@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev> <574069.patch.6c7f2ba5d373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069#discussion_r4326691217
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/fluxer/default.nix b/nixos/modules/services/web-apps/fluxer/default.nix
> @@ -0,0 +1,799 @@
> [...]
> +          proxyWebsockets = true;
> +          proxyPass = "${cfg.settings.internal.media_proxy_endpoint}/";
> +        };
> +
> +        locations."^~ /livekit/" = {
> +          recommendedProxySettings = true;
> +          proxyWebsockets = true;
> +          proxyPass = "${cfg.settings.internal.livekit_endpoint}/";

Same for caddy: this is unconditionally proxied, even when livekit is off. In that case, this fails to evaluate.
