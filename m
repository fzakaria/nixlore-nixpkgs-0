From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/garm: init
Date: Fri, 28 Aug 2026 08:08:05 +0000
Message-ID: <554709.rc3878977685@nixpkgs.nixlore.dev>
In-Reply-To: <554709.rc3871954244@nixpkgs.nixlore.dev>
References: <554709@nixpkgs.nixlore.dev> <554709.rc3871954244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554709#discussion_r3878977685
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/garm.md b/nixos/modules/services/continuous-integration/garm.md
> @@ -0,0 +1,129 @@
> [...]
> +
> +GARM requires `jwt_auth.secret` and `database.passphrase` to be set, and
> +validates both: the passphrase must be exactly 32 characters, and both values
> +have to pass a password strength check.
> +
> +```ShellSession
> +# install -d -m 0700 /var/lib/secrets
> +# tr -dc 'A-Za-z0-9' < /dev/urandom | head -c 48 > /var/lib/secrets/garm-jwt-secret

clarified the paragraph. The restriction is on the db passphrase, but this is the jwt secret.
