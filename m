From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm_12: init at 12.3.4
Date: Fri, 11 Sep 2026 11:15:54 +0000
Message-ID: <547612.rc3988597871@nixpkgs.nixlore.dev>
In-Reply-To: <547612.rc3938214928@nixpkgs.nixlore.dev>
References: <547612@nixpkgs.nixlore.dev> <547612.rc3938214928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547612#discussion_r3988597871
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

Sorry for being MIA, but I've been quite busy the past few days. I haven't done any testing, but I agree with @gepbird that I don't see why pnpm should be bundling `node-gyp`. If packages need it, it the `node-gyp` dependency should be added explicitly.

Given this is a major version bump, packages will already need manual changes regardless, so any eventual breakage related to this will be noticed and then we can decide whether we need to act on it.
