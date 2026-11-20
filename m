From: "thadguidry" <thadguidry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Contracts for file backups
Date: Fri, 20 Nov 2026 13:20:25 +0000
Message-ID: <522054.rc4642916086@nixpkgs.nixlore.dev>
In-Reply-To: <522054.rc3277555755@nixpkgs.nixlore.dev>
References: <522054@nixpkgs.nixlore.dev> <522054.rc3277555755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522054#discussion_r4642916086
X-GitHub-Login: thadguidry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -830,6 +889,79 @@ in
>                default = [ ];
>                example = [ "--cleanup-commits" ];
>              };
> +
> +            fileBackupContract = lib.mkOption {

I agree with @KiaraGrouwstra and also that if this is going to allow exposing metadata or serviceType or serviceOutput for 'capability' discovery, such as a 'fileBackup' then fileBackup should be a capability itself perhaps, and not a contract.  Imagine you had 3 providers.  They all could offer a 'service' of 'fileBackup' but there also could be a device, that doesn't 'offer a service', theres no provider, sla, etc. but simply has a capability of 'fileBackup' initiated by some remote command.

If we thought about what is a contract...Contracts in the wild, even pass through with devices, typically have properties such as CreationDate, Signer, Participants, Statements,  etc.

In your case, I dont see any properties like that, but instead more like capabilities or services.  So perhaps this draft needs more thought? And I'd also suggest looking outside Nix for concrete examples.

Ex.  Docker provides a capabilty CAP_NET_BIND_SERVICE
