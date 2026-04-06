From: "FlorianFreudiger" <FlorianFreudiger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Mon, 06 Apr 2026 21:24:31 +0000
Message-ID: <494870.rc3041777270@nixpkgs.nixlore.dev>
In-Reply-To: <494870.rc3040581145@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.rc3040581145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r3041777270
X-GitHub-Login: FlorianFreudiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kopia/repository-service.nix b/nixos/modules/services/backup/kopia/repository-service.nix
> @@ -0,0 +1,649 @@
> [...]
> +        description = ''
> +          WebDAV server URL.
> +          Mutually exclusive with {option}`urlFile`.
> +        '';
> +        example = "https://webdav.example.com/backup";
> +      };
> +
> +      urlFile = lib.mkOption {

User of this module here.
I would prefer if the `urlFile` option would be kept as I do not want to expose where exactly or on which provider I store my backups.

Additionally, while in my case I do not care about the username being exposed, keeping the `usernameFile` option available might be worth it too.
For example when the username contains private info like full name or email (as could be the case when accessing certain WebDAV cloud-storage providers)
