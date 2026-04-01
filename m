From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openthread-border-router: init at 0-unstable-2025-06-12
Date: Wed, 01 Apr 2026 20:47:00 +0000
Message-ID: <502388.rc3024560248@nixpkgs.nixlore.dev>
In-Reply-To: <502388.rc3024392883@nixpkgs.nixlore.dev>
References: <502388@nixpkgs.nixlore.dev> <502388.rc3024392883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502388#discussion_r3024560248
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
> @@ -0,0 +1,308 @@
> [...]
> +      enable = lib.mkDefault true;
> +      publish = {
> +        enable = lib.mkDefault true;
> +        userServices = lib.mkDefault true;
> +      };
> +    };
> +
> +    # Synchronize the services with the unit files defined in the source package

It is. the `# Sync with:` comment is meant to indicate that. The upstream file is pretty bare though. It reads options from an `EnvironmentFile` and uses a CMake-substituted `@EXEC_START_PRE@` for platform-specific scripts. Neither of those patterns translate to NixOS, so the service definition here builds the command line from typed options directly and adds the firewall calls inline. Happy to clarify the comment if it's misleading.
