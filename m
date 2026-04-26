From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmscon: 9.3.4 -> 9.3.5, nixos/kmscon: spawn kmscon on tty1 only if the display manager is disabled
Date: Sun, 26 Apr 2026 09:44:09 +0000
Message-ID: <513042.rc3143291850@nixpkgs.nixlore.dev>
In-Reply-To: <513042.patch.192343cd24bd@nixpkgs.nixlore.dev>
References: <513042@nixpkgs.nixlore.dev> <513042.patch.192343cd24bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513042#discussion_r3143291850
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
> @@ -156,7 +156,9 @@ in
>  
>      # tty1 is special: logind does not spawn autovt@tty1, it expects a static
>      # pull-in via getty.target. With getty@ suppressed, we must replace it.
> -    systemd.services."kmsconvt@tty1".wantedBy = [ "getty.target" ];
> +    systemd.services."kmsconvt@tty1".wantedBy = lib.optionals (!config.services.displayManager.enable) [
> +      "getty.target"
> +    ];

```suggestion
    systemd.services."getty.target".wants = lib.mkIf (!config.services.displayManager.enable) [
      "kmsconvt@tty1"
    ];
```

`mkIf` is preferrable over `optionals` since it doesn't do any assignment in case the conditional is false.
I also moved the dependency on to the target because that's how we do it for `autovt`, so it looks more consistent. Targets also define ordering by default.
