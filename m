From: "abkein" <abkein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/regreet: set greeter user home to a writable state dir
Date: Sat, 14 Nov 2026 06:12:19 +0000
Message-ID: <531211.rc4571871794@nixpkgs.nixlore.dev>
In-Reply-To: <531211.rc4569829452@nixpkgs.nixlore.dev>
References: <531211@nixpkgs.nixlore.dev> <531211.rc4569829452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531211#discussion_r4571871794
X-GitHub-Login: abkein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/regreet.nix b/nixos/modules/services/display-managers/regreet.nix
> @@ -147,6 +153,25 @@ in
> [...]
> +    ];
> +
> +    warnings = lib.optional ((user ? home) && (user.home == "/var/empty")) ''
> +      regreet: the home directory for user ${userName} is set to an immutable path.
> +      Consider setting
> +      ```
> +        users.users.${userName}.home = ${dataDir}; # Directory is created by this module automatically
> +      ```

\+
