From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dnscache: run under systemd natively without mutable state
Date: Fri, 16 Oct 2026 01:17:09 +0000
Message-ID: <574229.rc4289909410@nixpkgs.nixlore.dev>
In-Reply-To: <574229.patch.bb25e4297292@nixpkgs.nixlore.dev>
References: <574229@nixpkgs.nixlore.dev> <574229.patch.bb25e4297292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574229#discussion_r4289909410
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dnscache.nix b/nixos/tests/dnscache.nix
> @@ -0,0 +1,35 @@
> +{ ... }:
> +{
> +  name = "dnscache";
> +
> +  # Run local authoritative server (tinydns) and point dnscache at it. tinydns
> +  # listens on 127.0.0.2, dnscache on 127.0.0.1, so they share port 53 on
> +  # distinct loopback addresses.

this sounds a bit like LLM-speak to me, going into too much detail on the loopback addresses and ports.  and the "share port 53" is confusing IMO as well. how about simply:


```suggestion
  # Point dns cache at a local tinydns server.
```
