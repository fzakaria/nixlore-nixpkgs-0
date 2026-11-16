From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ersatztv-next: init at 0.2.4; ersatztv: 26.11.3 -> 26.11.6, fix default Next engine
Date: Mon, 16 Nov 2026 16:19:13 +0000
Message-ID: <581614.rc4588329984@nixpkgs.nixlore.dev>
In-Reply-To: <581614.patch.b7ead8f5f1a5@nixpkgs.nixlore.dev>
References: <581614@nixpkgs.nixlore.dev> <581614.patch.b7ead8f5f1a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581614#discussion_r4588329984
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ersatztv.nix b/nixos/tests/ersatztv.nix
> @@ -25,17 +27,29 @@
>        reconfiguredIp = (lib.head nodes.reconfigured.networking.interfaces.eth1.ipv4.addresses).address;
>      in
>      ''
> +      def api_key(machine):
> +          return machine.wait_until_succeeds(
> +              "jq -er .ApiKey /var/lib/ersatztv/config/api-secrets.json"
> +          ).strip()

Nit: rather than add a runtime dependency on `jq`, we could use `json.reads`?
