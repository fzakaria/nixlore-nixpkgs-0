From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pcscd: etc
Date: Fri, 17 Oct 2025 18:34:27 +0000
Message-ID: <452666.rc2440865677@nixpkgs.nixlore.dev>
In-Reply-To: <452666.patch.af05995b4d79@nixpkgs.nixlore.dev>
References: <452666@nixpkgs.nixlore.dev> <452666.patch.af05995b4d79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452666#discussion_r2440865677
X-GitHub-Login: h7x4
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

I'm not entirely sure how pcscd works, but isn't the idea that it will dynamically load drivers depending on the card you plug in? Will it work correctly if it's not allowed to toggle kernel modules? Or is it running the drivers in userspace?

I guess if this is debians upstream and they have been running this for a while without complaints, it should be fine.
