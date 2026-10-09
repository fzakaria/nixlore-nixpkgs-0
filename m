From: "KellanStevens" <KellanStevens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unifi-endpoint: init at 1.0.4-20; nixos/unifi-endpoint: init
Date: Fri, 09 Oct 2026 16:06:46 +0000
Message-ID: <566483.rc4232115792@nixpkgs.nixlore.dev>
In-Reply-To: <566483.rc4186263011@nixpkgs.nixlore.dev>
References: <566483@nixpkgs.nixlore.dev> <566483.rc4186263011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566483#discussion_r4232115792
X-GitHub-Login: KellanStevens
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

Good call, it doesn’t work. The helper copies the CA into /usr/local/share/ca-certificates or /etc/pki/ca-trust/source/anchors and then runs update-ca-certificates/update-ca-trust. Neither tool exists on NixOS, and /etc/ssl/certs is generated from the config anyway. I’ve added a note to the option description pointing to security.pki.certificateFiles. I’ve kept the unifi-endpoint group because the helper checks for it before cert install/uninstall, but I dropped the bit telling users to join it, since it doesn’t help on NixOS.
