From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] podman: 5.8.9 -> 6.1.4
Date: Mon, 26 Oct 2026 11:56:11 +0000
Message-ID: <566901.rc4376925574@nixpkgs.nixlore.dev>
In-Reply-To: <566901.patch.cd731290f728@nixpkgs.nixlore.dev>
References: <566901@nixpkgs.nixlore.dev> <566901.patch.cd731290f728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566901#discussion_r4376925574
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
> @@ -339,6 +353,13 @@ in
>              The options virtualisation.podman.dockerSocket.enable and virtualisation.docker.enable conflict, because only one can serve the socket.
>            '';
>          }
> +        {
> +          assertion = cfg.dns.openFirewall -> !isFirewallD;
> +          message = ''
> +            The option `virtualisation.podman.dns.openFirewall` can not be used with the `firewalld` firewall backend.

```suggestion
            The option `virtualisation.podman.dns.openFirewall` cannot be used with the `firewalld` firewall backend.
```
