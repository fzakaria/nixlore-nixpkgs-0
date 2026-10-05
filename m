From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unifi-endpoint: init at 1.0.4-20; nixos/unifi-endpoint: init
Date: Mon, 05 Oct 2026 16:22:35 +0000
Message-ID: <566483.rc4186263011@nixpkgs.nixlore.dev>
In-Reply-To: <566483.patch.ba0bdf6f9cf0@nixpkgs.nixlore.dev>
References: <566483@nixpkgs.nixlore.dev> <566483.patch.ba0bdf6f9cf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566483#discussion_r4186263011
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/unifi-endpoint.nix b/nixos/modules/programs/unifi-endpoint.nix
> @@ -0,0 +1,83 @@
> [...]
> +  options.programs.unifi-endpoint = {
> +    enable = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = ''
> +        Whether to enable UniFi Endpoint, Ubiquiti's UniFi Identity VPN and WiFi client.
> +
> +        Only members of the `unifi-endpoint` group can install workspace CA

Now that I think about it, have you tried installing certificates from the app?

Certs are usually managed via NixOS config as well, so I'm not sure if an app doing its own imperative thing next to NixOS would actually work.

(it's fine if managing certs from inside the app doesn't work, we should just note it down if that's the case.)
