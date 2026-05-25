From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Mon, 25 May 2026 07:07:42 +0000
Message-ID: <487711.rc3296596975@nixpkgs.nixlore.dev>
In-Reply-To: <487711.patch.c046c0c630cf@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.patch.c046c0c630cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r3296596975
X-GitHub-Login: qweered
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

1. Why not as a separate electronWrapHook attribute? For pnpm we use pnpmConfigHook and in your future pnpmBuildHook as separate atributes [`8da59b8` (#487046)](https://github.com/NixOS/nixpkgs/pull/487046/changes/8da59b8f176624862ce4abf710ef51048157d377)
2. Same question and reasoning for why in buildInputs and not in nativeBuildInputs
