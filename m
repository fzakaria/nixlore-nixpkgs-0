From: "Swarsel" <Swarsel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/homebox: set TMPDIR to fix uploading attachments/images
Date: Mon, 12 Jan 2026 19:28:22 +0000
Message-ID: <479022.rc2683595341@nixpkgs.nixlore.dev>
In-Reply-To: <479022.patch.db9da66ee4a7@nixpkgs.nixlore.dev>
References: <479022@nixpkgs.nixlore.dev> <479022.patch.db9da66ee4a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479022#discussion_r2683595341
X-GitHub-Login: Swarsel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
> @@ -116,7 +116,20 @@ in
> [...]
> +        #   failed to create modcache index dir: mkdir /var/empty/.cache: read-only file system
> +        HOME = "/var/lib/homebox";
> +        # Fix uploading/saving attachments/images:
> +        # [...] rename /tmp/ced4804c80b1ed1f6e88060f6d829db421e6dbf3a189715265900b5d6b0243ed.1889b3d16ab36e22.tmp /var/lib/homebox/data/5f42f81b-e9ad-4495-b6a6-9e9f704db30e/documents/ced4804c80b1ed1f6e88060f6d829db421e6dbf3a189715265900b5d6b0243ed: invalid cross-device link" [...]
> +        TMPDIR = "/var/lib/homebox/tmp";
> +      }
> +      // (lib.filterAttrs (_: v: v != null) cfg.settings);
> +      preStart = ''

In a similar sense, I would prefer is this only ran if `HBOX_STORAGE_CONN_STRING` has not been modified.
