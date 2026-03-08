From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Sun, 08 Mar 2026 23:09:56 +0000
Message-ID: <478109.rc2902573831@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2867570799@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2867570799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2902573831
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/containers.nix b/nixos/tests/nixos-test-driver/containers.nix
> @@ -0,0 +1,82 @@
> [...]
> +  containers = {
> +    c1 = {
> +      networking.firewall.enable = false;
> +      virtualisation.vlans = [ 1 ];
> +    };
> +    c2 = {
> +      networking.firewall.enable = false;
> +      virtualisation.vlans = [ 2 ];

Resolving this thread: fully agree on not needing manual in the nspawn containers in the first place (+this being an unrelated bug), firewall being on now (I think turning it off without needing it is wrong and potentially misleading for e.g. future test authors) and the DHCP part is also addressed.
