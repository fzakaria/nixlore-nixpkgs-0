From: "m1-s" <m1-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: Add extra required features
Date: Sun, 19 Apr 2026 15:52:38 +0000
Message-ID: <511413.rc3107091023@nixpkgs.nixlore.dev>
In-Reply-To: <511413.patch.1ecef5cad6dd@nixpkgs.nixlore.dev>
References: <511413@nixpkgs.nixlore.dev> <511413.patch.1ecef5cad6dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511413#discussion_r3107091023
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
> @@ -101,6 +123,12 @@ in
> [...]
>            "nixos-test"
>          ]
> +        ++ config.requiredFeatures.extraFeatures
> +        ++ lib.optional (
> +          builtins.length (lib.attrNames containers) > 0
> +          && builtins.length (lib.attrNames nodes) > 0
> +          && config.requiredFeatures.requireDevNetSandbox
> +        ) "devnet"

The `devnet` system feature does not exist. You just invented it here, right?

When nix tells me that I am missing the "devnet" system feature, I will add it to my nix config under `nix.settings.system-features` but that wont really do anything. We do not want the user to set a system feature. We want them to set `nix.settings.extra-sandbox-paths = [ "/dev/net" ];` so we should give them an error message that says this.
