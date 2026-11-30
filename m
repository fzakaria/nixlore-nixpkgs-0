From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bettbox: init at 1.20.3
Date: Mon, 30 Nov 2026 17:39:33 +0000
Message-ID: <555131.rc4743058815@nixpkgs.nixlore.dev>
In-Reply-To: <555131.patch.0b2ee2b7d394@nixpkgs.nixlore.dev>
References: <555131@nixpkgs.nixlore.dev> <555131.patch.0b2ee2b7d394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555131#discussion_r4743058815
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bettbox/package.nix b/pkgs/by-name/be/bettbox/package.nix
> @@ -0,0 +1,189 @@
> [...]
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  pubspecLock = lib.importJSON ./pubspec.lock.json;
> +
> +  # Under `__structuredAttrs = true`, passAsFile leaves pubspecLockFilePath empty.
> +  env.pubspecLockFilePath = "./pubspec.lock.json";

Please take a look at https://github.com/NixOS/nixpkgs/pull/562933 ; this should no longer be needed.
