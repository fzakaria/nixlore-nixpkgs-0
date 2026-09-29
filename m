From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] macaulay2: various cleanups
Date: Tue, 29 Sep 2026 21:38:49 +0000
Message-ID: <568020.rc4138596995@nixpkgs.nixlore.dev>
In-Reply-To: <568020.rc4138556796@nixpkgs.nixlore.dev>
References: <568020@nixpkgs.nixlore.dev> <568020.rc4138556796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568020#discussion_r4138596995
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/m2/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/m2/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace M2.el \
> +      --replace-fail 'defcustom M2-exe "M2"' 'defcustom M2-exe "${lib.getExe macaulay2}"'
> +  '';
> +
> +  meta = {
> +    inherit (macaulay2.meta) maintainers platforms;
> +    description = "Major mode for editing Macaulay2 source core";

I was reading "source core" as meaning the "core" Macaulay2 library, but I said it out loud and I see what you're saying.  Definitely a typo.
