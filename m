From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Mon, 19 Jan 2026 08:12:11 +0000
Message-ID: <478109.rc2703685745@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2701259657@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2701259657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2703685745
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/test-containers-bittorrent.nix b/nixos/tests/test-containers-bittorrent.nix
> @@ -0,0 +1,210 @@
> [...]
> +  # Some random file to serve.
> +  file = hostPkgs.hello.src;
> +
> +  internalRouterAddress = "192.168.3.1";
> +  internalClient1Address = "192.168.3.2";
> +  externalRouterAddress = "80.100.100.1";
> +  externalClient2Address = "80.100.100.2";
> +  externalTrackerAddress = "80.100.100.3";

I took these settings from the VM-based transmission test. Now I found out why they have been using those addresses: MiniUPnP refuses to work with them.

```
Jan 19 08:07:23 router systemd[1]: Starting MiniUPnP daemon...
Jan 19 08:07:23 router miniupnpd[240]: Error: option ext_ip contains reserved / private address 198.51.100.1, not public routable
Jan 19 08:07:23 router miniupnpd[240]: Error: option ext_ip contains reserved / private address 198.51.100.1, not public routable
Jan 19 08:07:23 router systemd[1]: miniupnpd.service: Control process exited, code=exited, status=1/FAILURE
Jan 19 08:07:23 router systemd[1]: miniupnpd.service: Failed with result 'exit-code'.
Jan 19 08:07:23 router systemd[1]: Failed to start MiniUPnP daemon.
```

(This comes from here: https://github.com/miniupnp/miniupnp/blob/2a74cb2f27cacf06d2b50c187e8f90aa1f5c2528/miniupnpd/miniupnpd.c#L998)
