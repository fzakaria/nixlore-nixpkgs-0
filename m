From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `update-from-overlay.py`: A cleaner bulk-update script
Date: Tue, 20 Jan 2026 06:49:31 +0000
Message-ID: <473079.rc2706989481@nixpkgs.nixlore.dev>
In-Reply-To: <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
References: <473079@nixpkgs.nixlore.dev> <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473079#discussion_r2706989481
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
> @@ -0,0 +1,203 @@
> [...]
> +        'basename': 'nongnu-devel-generated.nix',
> +        'nix_attributes': ['emacsPackages.nongnuDevelPackages']
> +    },
> +}
> +
> +# To make this script a bit noisy, let's set a logging hierarchy.
> +logging.basicConfig(
> +    level=logging.DEBUG,

Defaulting to `DEBUG` is too noisy to me.  What about defaulting to `INFO` or `WARNING` or even `ERROR` and add a `--log-level` cli flag?
