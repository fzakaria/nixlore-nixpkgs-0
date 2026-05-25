From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Mon, 25 May 2026 19:01:17 +0000
Message-ID: <487711.rc3299605466@nixpkgs.nixlore.dev>
In-Reply-To: <487711.rc3296596975@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.rc3296596975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r3299605466
X-GitHub-Login: RossSmyth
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

I think it makes sense to pnpm as you can just slap down the pnpm you want in `nativeBuildInputs` and it just works because it is added to PATH. For this we cannot do such a thing. So the alternative is something like:
```
electronWrapHook {
  electron = electron_38;
};
```
which just seems ugly to me.

For the hook in `buildInputs` vs. in `nativeBuildInputs`, I think it's just easier conceptually to place it in `buildInputs` since this is a host->host hook, and so splicing takes care of the Electron selected.
