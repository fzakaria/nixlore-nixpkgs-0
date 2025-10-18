From: "parrot7483" <parrot7483@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pcscd: etc
Date: Sat, 18 Oct 2025 10:24:24 +0000
Message-ID: <452666.rc2442041226@nixpkgs.nixlore.dev>
In-Reply-To: <452666.rc2440865677@nixpkgs.nixlore.dev>
References: <452666@nixpkgs.nixlore.dev> <452666.rc2440865677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452666#discussion_r2442041226
X-GitHub-Login: parrot7483
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pcscd.nix b/nixos/modules/services/hardware/pcscd.nix
> @@ -121,18 +121,40 @@ in
> [...]
> +        PrivateTmp = true;
> +        PrivateUsers = "identity";
> +        ProtectClock = true;
> +        ProtectControlGroups = true;
> +        ProtectHome = true;
> +        ProtectHostname = true;
> +        ProtectKernelLogs = true;
> +        ProtectKernelModules = true;

pcscd uses userspace drivers (loaded as .so libraries), not kernel modules. The USB CCID kernel driver is automatically loaded by udev when you plug in a reader. `ProtectKernelModules=true` is safe.

As you noted, Debian upstream uses it without issues, and my testing confirms everything works.
