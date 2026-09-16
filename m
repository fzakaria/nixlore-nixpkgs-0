From: "utopiatopia" <utopiatopia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Proton-Drive-CLI
Date: Wed, 16 Sep 2026 07:28:32 +0000
Message-ID: <550980.rc4023523038@nixpkgs.nixlore.dev>
In-Reply-To: <550980.patch.c81441aada8a@nixpkgs.nixlore.dev>
References: <550980@nixpkgs.nixlore.dev> <550980.patch.c81441aada8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550980#discussion_r4023523038
X-GitHub-Login: utopiatopia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    installPhase = ''
> +      mkdir -p $out/bin
> +      cp $src $out/bin/proton-drive-cli
> +      chmod +x $out/bin/proton-drive-cli
> +    '';
> +  };
> +in
> +buildFHSEnv {

This works, however I don't see a good reason to use this over just [patching the binary](https://nixos.org/manual/nixpkgs/unstable/#setup-hook-autopatchelfhook). Doing a quick search of the code, there is no use of FHS directories that Nix (AFAIK) doesn't use (i.e. `*/lib`, `*/bin`, `/sbin`) besides by the linker.
