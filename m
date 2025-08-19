From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.calfw: init at 0-unstable-2025-05-02
Date: Tue, 19 Aug 2025 01:28:11 +0000
Message-ID: <434850.rc2283824946@nixpkgs.nixlore.dev>
In-Reply-To: <434850.patch.fd5eb3ffc352@nixpkgs.nixlore.dev>
References: <434850@nixpkgs.nixlore.dev> <434850.patch.fd5eb3ffc352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434850#discussion_r2283824946
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/calfw/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/calfw/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +}:
> +
> +trivialBuild {
> +  pname = "calfw";
> +  version = "0-unstable-2025-05-02";
> +  src = fetchFromGitHub {
> +    owner = "haji-ali";
> +    repo = "emacs-calfw";

I am not sure about **replacing** `calfw` with a fork, especially since that fork seems not popular.

In addition, we try to keep the number of `manual-packages` small.

So I think we should first try to get this fork on MELPA by communicating with the author of this fork, maintainers of MELPA and maybe the author of the original `calfw`.  This fork can use the name `calfw` on MELPA, which means it will replace the original `calfw`, or it can use some other name, which means it will not replace the original `calfw`.  Note that MELPA packages will be added to Nixpkgs automatically.

If that will not happen for some reason, I think we can add this fork to `manual-pakcages` in Nixpkgs using a name other than `calfw`, i.e., not replacing the original `calfw`.
