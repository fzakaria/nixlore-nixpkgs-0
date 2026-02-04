From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mockgen: modernize
Date: Wed, 04 Feb 2026 14:33:08 +0000
Message-ID: <486075.rc2764325382@nixpkgs.nixlore.dev>
In-Reply-To: <486075.patch.f16b566f1230@nixpkgs.nixlore.dev>
References: <486075@nixpkgs.nixlore.dev> <486075.patch.f16b566f1230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486075#discussion_r2764325382
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mockgen/package.nix b/pkgs/by-name/mo/mockgen/package.nix
> @@ -24,27 +23,19 @@ buildGoModule rec {
> [...]
> -    command = "mockgen -version";
> -    version = ''
> -      v${version}
> -      Commit: unknown
> -      Date: 1970-01-01T00:00:00Z
> -    '';
> -  };
> +  passthru.tests.version = versionCheckHook;

not quite, good try though. sorry, wasn't clear enough the first time around.

https://github.com/NixOS/nixpkgs/blob/80f68522d202246839abb2dd2b2f87705364ad3e/doc/hooks/versionCheckHook.section.md
