From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frigate: drop the write^execute restriction
Date: Sat, 17 Oct 2026 12:39:10 +0000
Message-ID: <575222.rc4302683154@nixpkgs.nixlore.dev>
In-Reply-To: <575222.patch.d164db8ef3da@nixpkgs.nixlore.dev>
References: <575222@nixpkgs.nixlore.dev> <575222.patch.d164db8ef3da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575222#discussion_r4302683154
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -818,8 +819,9 @@ in
>          ProtectKernelTunables = true;
>          ProtectSystem = "strict";
>  
> -        # No JIT compilation
> -        MemoryDenyWriteExecute = true;
> +        # OpenVINO appears to `mprotect(PROT_READ|PROT_WRITE|PROT_EXEC)` as confirmed by strace
> +        # when compiling a model although I can't seem to find where in the source code it does so.

```suggestion
        # OpenVINO calls `mprotect(PROT_READ|PROT_WRITE|PROT_EXEC)` when compiling a model
```

I think we should just state the facts here. This has been shown.
