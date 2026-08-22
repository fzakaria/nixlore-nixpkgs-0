From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] greenlight: init at 3.8.2.4; nixos/greenlight: init
Date: Sat, 22 Aug 2026 16:34:40 +0000
Message-ID: <550046.rc3836486354@nixpkgs.nixlore.dev>
In-Reply-To: <550046.patch.24673210d004@nixpkgs.nixlore.dev>
References: <550046@nixpkgs.nixlore.dev> <550046.patch.24673210d004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550046#discussion_r3836486354
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/greenlight.nix b/nixos/modules/services/web-apps/greenlight.nix
> @@ -0,0 +1,575 @@
> [...]
> +    systemd.services."greenlight-seeder" = {
> +      script = ''
> +        set -o pipefail -o nounset
> +        shopt -s inherit_errexit
> +        ${loadCredentialsIntoEnv}
> +
> +        export DATABASE_PASSWORD="''${DATABASE_PASSWORD:-}"
> +        export DATABASE_URL="postgresql://${lib.strings.escapeURL cfg.database.user}:$DATABASE_PASSWORD@${lib.strings.escapeURL cfg.database.host}/${lib.strings.escapeURL cfg.database.name}"

i assume by default database will be on unix socket?

if user provides a database port, how would it be hooked into here? it seems i can't find references of `database.port` outside of assertions
