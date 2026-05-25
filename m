From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Mon, 25 May 2026 18:57:37 +0000
Message-ID: <487711.rc3299594730@nixpkgs.nixlore.dev>
In-Reply-To: <487711.rc3296596975@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.rc3296596975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r3299594730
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

1. Why should it be separate? This logically connects the Electron that is being used to the hook. We are not, and cannot, execute Electron in this hook from PATH so there's not a great way of searching for the Electron to wrap without making the user provide the Electron via a function. 
2. This makes it so that splicing selects the correct Electron. There are other frameworks that do their host hooks this way.
