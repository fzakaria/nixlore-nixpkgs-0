From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/pgadmin: Apply more hardening settings
Date: Mon, 13 Oct 2025 17:41:38 +0000
Message-ID: <449299.rc2426959884@nixpkgs.nixlore.dev>
In-Reply-To: <449299.patch.3d4b08cd40ae@nixpkgs.nixlore.dev>
References: <449299@nixpkgs.nixlore.dev> <449299.patch.3d4b08cd40ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449299#discussion_r2426959884
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/pgadmin.nix b/nixos/modules/services/admin/pgadmin.nix
> @@ -232,17 +234,20 @@ in
>          CapabilityBoundingSet = "";
>          LockPersonality = true;
>          MemoryDenyWriteExecute = true;
> +        MountAPIVFS = true;

From the docs:
>Note that this option has no effect unless used in conjunction with RootDirectory=/RootImage= as these four mounts are generally mounted in the host anyway,

Shouldn't we add this, too?
