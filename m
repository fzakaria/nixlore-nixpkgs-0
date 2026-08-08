From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] freenet-core: init at 0.2.106, nixos/freenet-core: add service
Date: Sat, 08 Aug 2026 07:15:31 +0000
Message-ID: <545814.rc3740236890@nixpkgs.nixlore.dev>
In-Reply-To: <545814.patch.6d90761131fd@nixpkgs.nixlore.dev>
References: <545814@nixpkgs.nixlore.dev> <545814.patch.6d90761131fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545814#discussion_r3740236890
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/freenet-core.nix b/nixos/modules/services/networking/freenet-core.nix
> @@ -0,0 +1,180 @@
> [...]
> +        Restart = "on-failure";
> +        # Exit 42 also signals a fatal listener failure and must remain restartable.
> +        RestartPreventExitStatus = [ 43 ];
> +        RestartSec = 10;
> +        TimeoutStopSec = 45;
> +
> +        CapabilityBoundingSet = "";
> +        LockPersonality = true;

I think adding an explicit:
```
# Required for wasm JIT
MemoryDenyWriteExecute = false;
```
would be nice, self documenting for the future (and in if someone did something weird like set `systemd.services.*.servicConfig.MemoryDenyWriteExecute = true;` it would at least error at build instead of runtime.
