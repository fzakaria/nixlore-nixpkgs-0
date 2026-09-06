From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm_12: init at 12.3.4
Date: Sun, 06 Sep 2026 21:23:13 +0000
Message-ID: <547612.rc3945306101@nixpkgs.nixlore.dev>
In-Reply-To: <547612.rc3938214928@nixpkgs.nixlore.dev>
References: <547612@nixpkgs.nixlore.dev> <547612.rc3938214928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547612#discussion_r3945306101
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/generic-rust.nix b/pkgs/development/tools/pnpm/generic-rust.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +  postInstall = ''
> +    makeWrapper "$out"/bin/pnpm "$out"/bin/pnpx \
> +      --add-flag "dlx"
> +
> +    ln -s "$out"/bin/pnpm "$out"/bin/pn
> +    ln -s "$out"/bin/pnpx "$out"/bin/pnx
> +  '';

Ugh, it's in there, but not next to the other binaries. I'm not sure it's even supposed to be there, `node-gyp` is a separate package 🤔 

I'll add those, nice catch.
