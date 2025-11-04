From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oink: update service options to pass secrets via file
Date: Tue, 04 Nov 2025 21:35:47 +0000
Message-ID: <457573.rc2492111431@nixpkgs.nixlore.dev>
In-Reply-To: <457573.patch.34870c39740f@nixpkgs.nixlore.dev>
References: <457573@nixpkgs.nixlore.dev> <457573.patch.34870c39740f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457573#discussion_r2492111431
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/oink.nix b/nixos/modules/services/networking/oink.nix
> @@ -20,14 +20,36 @@ in
> [...]
>          type = lib.types.str;
> -        description = "Secret API key to use when modifying DNS records.";
> +        default = "";
> +        description = ''
> +          Secret API key to use when modifying DNS records.
> +
> +          This option is discouraged as it makes the API key world-readable. Use {option}`secretApiKeyFile` instead.
> +        '';

sorry, but I think these options should be definitely deprecated with `mkRemovedOptionModule`.
It is a trap people might fall into. I do not really want to encourage it.

By removing this the `assertions` are no longer necessary, the code gets simpler. The downside its a change you have to add to the release-notes.

if they want to use it this way the users could still use something like:

```nix
apiKeyFile = pkgs.writeText "api-key" "secret";
```
