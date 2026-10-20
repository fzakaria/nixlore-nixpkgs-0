From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/56] nixos/fluxer: init module
Date: Tue, 20 Oct 2026 15:25:54 +0000
Message-ID: <574069.rc4326791335@nixpkgs.nixlore.dev>
In-Reply-To: <574069.patch.537ca37b29cd@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev> <574069.patch.537ca37b29cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069#discussion_r4326791335
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fluxer/seaweedfs.nix b/nixos/modules/services/networking/fluxer/seaweedfs.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +        ${lib.getExe pkgs.seaweedfs} mini \
> +          -s3 \
> +          -dir="$STATE_DIRECTORY" \
> +          -master.telemetry=false \
> +          -bucket=${lib.join "," (lib.attrValues cfg.settings.s3.bucket)} \
> +          -admin.user="$(cat $CREDENTIALS_DIRECTORY/FLUXER_S3_ADMIN_USER)" \
> +          -admin.password="$(cat $CREDENTIALS_DIRECTORY/FLUXER_S3_ADMIN_PASS)" \

These don't seem to be supplied from anywhere?
