From: "Qusic" <Qusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm_12: init at 12.3.4
Date: Fri, 04 Sep 2026 22:14:49 +0000
Message-ID: <547612.rc3938214928@nixpkgs.nixlore.dev>
In-Reply-To: <547612.patch.e351ab90ce70@nixpkgs.nixlore.dev>
References: <547612@nixpkgs.nixlore.dev> <547612.patch.e351ab90ce70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547612#discussion_r3938214928
X-GitHub-Login: Qusic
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

i see upstream archive ships `node-gyp` too but it seems missing here. is it expected?

also shell completions are not installed either.
