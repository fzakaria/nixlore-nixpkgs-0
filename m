From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Sun, 21 Jun 2026 20:40:36 +0000
Message-ID: <442904.rc3449034145@nixpkgs.nixlore.dev>
In-Reply-To: <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev> <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#discussion_r3449034145
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/portmaster.nix b/nixos/modules/services/networking/portmaster.nix
> @@ -0,0 +1,759 @@
> [...]
> +                --silent \
> +                --show-error \
> +                --fail \
> +                --noproxy '*' \
> +                --max-time 30 \
> +                --header "Content-Type: application/json" \
> +                --data-binary @"$profile" \
> +                ${escapeShellArg managedProfilesImportUrl})"

There must be some way of signifying which configuration snippet broke the service. Currently, it just fails with a cryptic curl error:
```
Jun 21 23:35:26 eonwe systemd[1]: Starting Sync declarative Portmaster managed profiles...
Jun 21 23:35:26 eonwe portmaster-managed-profiles-start[249719]: curl: (22) The requested URL returned error: 422
Jun 21 23:35:26 eonwe systemd[1]: portmaster-managed-profiles.service: Main process exited, code=exited, status=22/n/a
Jun 21 23:35:26 eonwe systemd[1]: portmaster-managed-profiles.service: Failed with result 'exit-code'.
Jun 21 23:35:26 eonwe systemd[1]: Failed to start Sync declarative Portmaster managed profiles.
```
