From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/peertube-runner: init module
Date: Thu, 24 Jul 2025 12:35:46 +0000
Message-ID: <427007.rc2228396809@nixpkgs.nixlore.dev>
In-Reply-To: <427007.patch.f200c10c8a1d@nixpkgs.nixlore.dev>
References: <427007@nixpkgs.nixlore.dev> <427007.patch.f200c10c8a1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427007#discussion_r2228396809
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/peertube.nix b/nixos/tests/web-apps/peertube.nix
> @@ -152,14 +176,46 @@ import ../make-test-python.nix (
> [...]
> +      # Generate registration token.
> +      client.succeed(f"curl --fail -X POST -H 'Authorization: Bearer {access_token}' http://peertube.local:9000/api/v1/runners/registration-tokens/generate")
> +      # Get registration token, and put it where `registrationTokenFile` from the
> +      # peertube-runner module points to.
> +      client.succeed(
> +        f"curl --fail -H 'Authorization: Bearer {access_token}' http://peertube.local:9000/api/v1/runners/registration-tokens" \
> +        " | jq --raw-output '.data[0].registrationToken'" \
> +        " > /etc/peertube-runner-registration-token"

Maybe put the expected path into a `let in` block, *juuuuust* to make sure that they're always changed together?
