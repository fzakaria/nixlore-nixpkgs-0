From: "benjamindoron" <benjamindoron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Thu, 18 Dec 2025 00:49:27 +0000
Message-ID: <446307.rc2629110492@nixpkgs.nixlore.dev>
In-Reply-To: <446307.rc2624688144@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev> <446307.rc2624688144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#discussion_r2629110492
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

Yes. After dropping that line, `cscli metrics` shows that CrowdSec is parsing both my Nginx logs, which are files (I added the crowdsec user to the nginx group), as well as my Authelia logs in the journal.
