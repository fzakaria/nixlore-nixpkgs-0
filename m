From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] greenlight: init at 3.8.2.4; nixos/greenlight: init
Date: Sun, 30 Aug 2026 09:16:46 +0000
Message-ID: <550046.rc3888969633@nixpkgs.nixlore.dev>
In-Reply-To: <550046.rc3886650097@nixpkgs.nixlore.dev>
References: <550046@nixpkgs.nixlore.dev> <550046.rc3886650097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550046#discussion_r3888969633
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/greenlight.nix b/nixos/modules/services/web-apps/greenlight.nix
> @@ -0,0 +1,574 @@
> [...]
> +    systemd.services."greenlight-seeder" = {
> +      script = ''
> +        set -o pipefail -o nounset
> +        shopt -s inherit_errexit
> +        ${loadCredentialsIntoEnv}
> +
> +        export DATABASE_PASSWORD="''${DATABASE_PASSWORD:-}"
> +        export DATABASE_URL="${databaseUrl}"

Ah, I see, thanks!
