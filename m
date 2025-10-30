From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] all-packages: do not export lib functions from pkgs
Date: Thu, 30 Oct 2025 12:29:41 +0000
Message-ID: <455775.rc2477919367@nixpkgs.nixlore.dev>
In-Reply-To: <455775.patch.03bb7d81954d@nixpkgs.nixlore.dev>
References: <455775@nixpkgs.nixlore.dev> <455775.patch.03bb7d81954d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455775#discussion_r2477919367
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -496,6 +496,7 @@ mapAliases {
>    docker_27 = throw "'docker_27' has been removed because it has been unmaintained since May 2025. Use docker_28 or newer instead."; # Added 2025-06-15
>    dockerfile-language-server-nodejs = lib.warnOnInstantiate "'dockerfile-language-server-nodejs' has been renamed to 'dockerfile-language-server'" dockerfile-language-server; # Added 2025-09-12
>    dolphin-emu-beta = throw "'dolphin-emu-beta' has been renamed to/replaced by 'dolphin-emu'"; # Converted to throw 2025-10-27
> +  dontRecurseIntoAttrs = throw "dontRecurseIntoAttrs has been removed from pkgs, use `lib.dontRecurseIntoAttrs` instead"; # Added 2025-10-30

@emilazy what do you think about these? Is a throw enough or do we need to go through a warning? If so: how do we attach a warning properly? You did some research about that, IIRC.
