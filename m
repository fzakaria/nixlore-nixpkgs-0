From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/ovn: init module
Date: Mon, 26 Oct 2026 03:20:11 +0000
Message-ID: <566699.rc4373678238@nixpkgs.nixlore.dev>
In-Reply-To: <566699.rc4290674937@nixpkgs.nixlore.dev>
References: <566699@nixpkgs.nixlore.dev> <566699.rc4290674937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566699#discussion_r4373678238
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/ovn.md b/nixos/modules/virtualisation/ovn.md
> @@ -0,0 +1,274 @@
> [...]
> +          transport = "ssl";
> +          role = "ovn-controller";
> +        };
> +        administration = {
> +          address = "0.0.0.0";
> +          port = 16642;
> +          transport = "ssl";
> +          role = null;

I was hoping I won't need to go into relays here, but I guess I'll have to. The upstream recommendation to

> restrict access to the above mentioned port so that only trusted machines can connect to it

seems inadequate, especially since NixOS firewall allowedTCPPorts has no source-IP based filtering.

---

I am exploring splitting SSL contexts between ovn-controllers and ovn-northd's via co-located relays: relays would serve controllers and regular dbs will serve northd's. I'll keep the PR as draft while I polish rough edges.
