From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Mon, 25 May 2026 19:28:20 +0000
Message-ID: <487711.rc3299678220@nixpkgs.nixlore.dev>
In-Reply-To: <487711.rc3296596975@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.rc3296596975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r3299678220
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/electron-wrap.section.md b/doc/hooks/electron-wrap.section.md
> @@ -0,0 +1,149 @@
> [...]
> +  };
> +
> +  npmConfigHook = pnpmConfigHook;
> +
> +  # Must be in buildInputs since the Electron is the
> +  # Electron running on the host machine
> +  buildInputs = [
> +    electron.electronWrapHook

`pnpm` is used at build-time and `electron` is used at runtime, so they're not comparable. I was initially wary of this approach, but the alternatives are worse. If you want electron from `PATH`, you'd need `targetPkgs.electron` or such - most packages would be liable to get it wrong, and we need proper education on dependencies and cross-compilation before we start enforcing stuff like that.
