From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rauc: init module
Date: Thu, 13 Nov 2025 12:27:49 +0000
Message-ID: <460905.rc2523274161@nixpkgs.nixlore.dev>
In-Reply-To: <460905.patch.a3c3bcffa469@nixpkgs.nixlore.dev>
References: <460905@nixpkgs.nixlore.dev> <460905.patch.a3c3bcffa469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460905#discussion_r2523274161
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/rauc.nix b/nixos/modules/services/hardware/rauc.nix
> @@ -0,0 +1,191 @@
> [...]
> +        description = "RAUC A/B update service";
> +        wants = [ "basic.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +        after = [
> +          "dbus.service"
> +        ];
> +        serviceConfig = {
> +          Type = "simple";

This should be `Type=dbus` and set `BusName` as well as using the mount directory as the RuntimeDirectory, please see [upstream service file](https://github.com/rauc/rauc/blob/8807188a9eb197d63e2e4ce88c30de7e704c3ce5/data/rauc.service.in#L4).
