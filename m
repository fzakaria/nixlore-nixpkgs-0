From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/podman: Create user 'containers'
Date: Thu, 27 Nov 2025 13:21:40 +0000
Message-ID: <447424.rc2568659179@nixpkgs.nixlore.dev>
In-Reply-To: <447424.patch.e95a85fac64a@nixpkgs.nixlore.dev>
References: <447424@nixpkgs.nixlore.dev> <447424.patch.e95a85fac64a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447424#discussion_r2568659179
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
> @@ -315,6 +315,15 @@ in
>  
>        users.groups.podman = { };
>  
> +      # User 'containers' is required by podman when running in rootful mode with --userns=auto
> +      users.users.containers = {
> +        isSystemUser = true;
> +        autoSubUidGidRange = true;

I saw https://github.com/NixOS/nixpkgs/issues/259588 and we don't use `autoSubUidGidRange` for system user in-tree, idk if this will create a new problem, investigating
