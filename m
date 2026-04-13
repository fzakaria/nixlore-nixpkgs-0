From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comodoro: 0.1.2 -> 1.0.0
Date: Mon, 13 Apr 2026 18:12:23 +0000
Message-ID: <489528.rc3074925635@nixpkgs.nixlore.dev>
In-Reply-To: <489528.rc2830694221@nixpkgs.nixlore.dev>
References: <489528@nixpkgs.nixlore.dev> <489528.rc2830694221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489528#discussion_r3074925635
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comodoro/package.nix b/pkgs/by-name/co/comodoro/package.nix
> @@ -1,55 +1,105 @@
> [...]
> +
> +  emulator = stdenv.hostPlatform.emulator buildPackages;
> +  exe = stdenv.hostPlatform.extensions.executable;
> +
> +  # TODO: remove warning for the next release
> +  buildDeprecatedFeature = lib.warnIf (args ? withTcp) "withTcp is no longer needed, remove it" true;
> +  # notify feature is part of default cargo features
> +  hasNotifyFeature = !buildNoDefaultFeatures || builtins.elem "notify" buildFeatures;

The feature requires dbus which is, IMO, a consequent dependency. By default it is on, but I want to let users the possibility to disable it.
