From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/nebula: short-circuit connectivity checks
Date: Tue, 09 Dec 2025 17:23:00 +0000
Message-ID: <469058.rc2603602933@nixpkgs.nixlore.dev>
In-Reply-To: <469058.patch.a4dd77bcfde7@nixpkgs.nixlore.dev>
References: <469058@nixpkgs.nixlore.dev> <469058.patch.a4dd77bcfde7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469058#discussion_r2603602933
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nebula/reload.nix b/nixos/tests/nebula/reload.nix
> @@ -72,7 +72,7 @@ in
>  
>        # Restart nebula to pick up the keys.
>        lighthouse.systemctl("restart nebula@smoke.service")
> -      lighthouse.succeed("ping -c5 10.0.100.1")
> +      lighthouse.wait_until_succeeds("ping -c1 -W1 10.0.100.1")

```suggestion
      lighthouse.wait_until_succeeds("ping -c1 -W1 10.0.100.1", timeout=10)
```
Probably an oversight? I don't think we need the default 900s timeout here if it was previously just 5 pings.
