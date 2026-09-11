From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm_12: init at 12.3.4
Date: Fri, 11 Sep 2026 11:12:03 +0000
Message-ID: <547612.rc3988571534@nixpkgs.nixlore.dev>
In-Reply-To: <547612.rc3938214928@nixpkgs.nixlore.dev>
References: <547612@nixpkgs.nixlore.dev> <547612.rc3938214928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547612#discussion_r3988571534
X-GitHub-Login: gepbird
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

We almost certainly don't need node-gyp to be outputted by pnpm, I tried removing it from pnpm 11 and it doesn't seem to cause any issues for a few packages I tested.
There are other node modules (yallist, isexe, etc.) and binaries (node-which, nopt, semver) which may or may not be required by older pnpm, since the node based version will be eventually removed, I don't think its worth going through it and removing unused files while making sure we don't break anything.
