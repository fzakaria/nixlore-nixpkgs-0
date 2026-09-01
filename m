From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/screego: apply systemd hardening
Date: Tue, 01 Sep 2026 05:10:38 +0000
Message-ID: <550508.rc3900955280@nixpkgs.nixlore.dev>
In-Reply-To: <550508.patch.1b241d753be0@nixpkgs.nixlore.dev>
References: <550508@nixpkgs.nixlore.dev> <550508.patch.1b241d753be0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550508#discussion_r3900955280
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/screego.nix b/nixos/modules/services/web-apps/screego.nix
> @@ -90,6 +90,47 @@ in
> [...]
> +          CapabilityBoundingSet = [ "" ];
> +          DevicePolicy = "closed";
> +          LockPersonality = true;
> +          NoNewPrivileges = true;
> +          PrivateDevices = true;
> +          PrivateTmp = true;
> +          PrivateUsers = true;
> +          ProtectSystem = "full";

Would this break anything?

```suggestion
          ProtectSystem = "strict";
```
