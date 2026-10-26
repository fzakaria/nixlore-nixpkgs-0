From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] podman: 5.8.9 -> 6.1.4
Date: Mon, 26 Oct 2026 06:51:38 +0000
Message-ID: <566901.rc4374634618@nixpkgs.nixlore.dev>
In-Reply-To: <566901.patch.e6dfba8a8c8e@nixpkgs.nixlore.dev>
References: <566901@nixpkgs.nixlore.dev> <566901.patch.e6dfba8a8c8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566901#discussion_r4374634618
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -229,6 +229,49 @@
>    Deployments running the server and worker in the same network namespace must also set at least the worker
>    `AUTHENTIK_LISTEN__HTTP` address so that the server and worker do not bind to the same address.
>  
> +- `podman` has been updated to Podman 6.
> +  - BoltDB support was dropped. Podman has been automatically migrating to SQLite since 5.8.0 on system reboots.
> +  - `iptables` support was dropped, Podman now unconditionally uses its `nftables` backend.
> +    This has the side effect that dns in custom networks no longer work without a corresponding firewall rule.

```suggestion
    This has the side effect that DNS in custom networks no longer works for rootful containers without a corresponding firewall rule.
```
Rootless custom networks sit inside the rootless netns behind pasta, so the host firewall doesn't affect them. Saying so saves rootless users from adding rules they don't need.
