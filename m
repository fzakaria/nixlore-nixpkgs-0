From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Tue, 28 Apr 2026 17:59:29 +0000
Message-ID: <494870.rc3156213650@nixpkgs.nixlore.dev>
In-Reply-To: <494870.patch.fc76e9d4f6bd@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.patch.fc76e9d4f6bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r3156213650
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kopia/snapshot-service.nix b/nixos/modules/services/backup/kopia/snapshot-service.nix
> @@ -0,0 +1,180 @@
> [...]
> +          serviceConfig = {
> +            Type = "oneshot";
> +            User = backup.user;
> +            StateDirectory = "kopia/${name}";
> +            PrivateTmp = true;
> +            NoNewPrivileges = true;
> +            ProtectSystem = "strict";
> +            ReadWritePaths = [

I may be wrong on this, but for all `ReadWritePaths` instances; don't these need to contain the secret file paths as well?
