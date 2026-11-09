From: "nikolaiser" <nikolaiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omada-software-controller: fix stop handling and firewall ports
Date: Mon, 09 Nov 2026 15:49:29 +0000
Message-ID: <563182.rc4514731711@nixpkgs.nixlore.dev>
In-Reply-To: <563182.patch.1e08d88927fa@nixpkgs.nixlore.dev>
References: <563182@nixpkgs.nixlore.dev> <563182.patch.1e08d88927fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563182#discussion_r4514731711
X-GitHub-Login: nikolaiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/omada.nix b/nixos/modules/services/networking/omada.nix
> @@ -134,6 +143,7 @@ in
>          ++ lib.optionals cfg.openFirewallWebPorts [
>            8043 # web port (HTTPS)
>            8088 # web port (HTTP)
> +          8843 # portal port (HTTPS)

Since the 8843 is the captive portal port it may be irrelevant for the installations that don't use this feature. So it may be cleaner to extract it into a separate option. Not blocking though
