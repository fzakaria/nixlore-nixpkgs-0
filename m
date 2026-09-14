From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: add autoBalance option
Date: Mon, 14 Sep 2026 04:58:15 +0000
Message-ID: <540675.rc4002317030@nixpkgs.nixlore.dev>
In-Reply-To: <540675.patch.f7a0dd40cb56@nixpkgs.nixlore.dev>
References: <540675@nixpkgs.nixlore.dev> <540675.patch.f7a0dd40cb56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540675#discussion_r4002317030
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/btrfs.nix b/nixos/modules/tasks/filesystems/btrfs.nix
> @@ -113,6 +162,102 @@ in
> [...]
> +              ];
> +              # avoid contending with scrub for I/O if both are enabled
> +              after = [ "btrfs-scrub-${fs'}.service" ];
> +
> +              serviceConfig = {
> +                # simple and not oneshot, otherwise ExecStop is not used
> +                Type = "simple";
> +                Nice = 19;

```suggestion
                Nice = 19;
                CPUSchedulingPolicy = "idle";
```
