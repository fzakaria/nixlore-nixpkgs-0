From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] playit: init at 2.1.0, nixos/playit: init module
Date: Sat, 14 Nov 2026 09:48:56 +0000
Message-ID: <587981.rc4572872977@nixpkgs.nixlore.dev>
In-Reply-To: <587981.rc4571874118@nixpkgs.nixlore.dev>
References: <587981@nixpkgs.nixlore.dev> <587981.rc4571874118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587981#discussion_r4572872977
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/playit/package.nix b/pkgs/by-name/pl/playit/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  meta = {
> +    mainProgram = "playit-cli";
> +    description = "Tool to expose game servers running on a local machine to the internet";
> +    homepage = "https://github.com/playit-cloud/playit-agent";
> +    changelog = "https://github.com/playit-cloud/playit-agent/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.bsd2;
> +    maintainers = with lib.maintainers; [ pedorich-n ];
> +    platforms = lib.platforms.linux;

Awesome! 
Can you try to build this branch on a Mac? I expect it needs a few `isLinux`/`isDarwin` gates (the patchelf rpath, desktop/icon install, `playitd-tray`, maybe some extra inputs, etc).
If it turns out not to be too complex, let's fold it into this PR. Otherwise, let's make a separate PR scoped to Mac support.
