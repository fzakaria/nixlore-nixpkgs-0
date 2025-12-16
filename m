From: "benjamindoron" <benjamindoron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Tue, 16 Dec 2025 20:48:38 +0000
Message-ID: <446307.rc2624688144@nixpkgs.nixlore.dev>
In-Reply-To: <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.patch.72de654bfaff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2624688144
X-GitHub-Login: benjamindoron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -706,10 +706,6 @@ in
> [...]
>              LockPersonality = true;
>              RemoveIPC = true;
> -            ReadWritePaths = [
> -              rootDir
> -              confDir
> -            ];
>              ProtectSystem = "strict";
>              PrivateUsers = true;

This prevents the service from using the group memberships it's been given, which means that logs can't be read. I encountered this for systemd-journal logs, but it would trigger for file-based logs next.
