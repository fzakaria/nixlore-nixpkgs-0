From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/papra: Improve module definition; Harden systemd service
Date: Sun, 23 Aug 2026 11:28:09 +0000
Message-ID: <550771.rc3838386077@nixpkgs.nixlore.dev>
In-Reply-To: <550771.patch.993da1330864@nixpkgs.nixlore.dev>
References: <550771@nixpkgs.nixlore.dev> <550771.patch.993da1330864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550771#discussion_r3838386077
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/papra.nix b/nixos/modules/services/web-apps/papra.nix
> @@ -37,31 +45,101 @@ in
> [...]
> +              default = "file:/var/lib/papra/db.sqlite";
> +              description = ''
> +                The URL of the database.
> +                See <https://docs.papra.app/self-hosting/configuration/#database_url> for more information.
> +
> +                ::: {.note}
> +                When using `file:`, make sure the parent directory has the correct
> +                read and write permissions so the service can access it.

This comment seems a bit misleading, considering that some `file:` variants are automatically handled. How about something like this instead?


```suggestion
                When specifying a `file:` URL with an absolute path, the path
                will be automatically added to the sandbox. If you use a different
                type of path, you might need to add it to the systemd service's
                {option}`ReadWritePaths` configuration manually. 
```
