From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `update-from-overlay.py`: A cleaner bulk-update script
Date: Tue, 20 Jan 2026 07:04:38 +0000
Message-ID: <473079.rc2707031953@nixpkgs.nixlore.dev>
In-Reply-To: <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
References: <473079@nixpkgs.nixlore.dev> <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473079#discussion_r2707031953
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
> @@ -0,0 +1,203 @@
> [...]
> +    """
> +    log.debug('BEGIN')
> +    location = elisp_packages_set[name]['location']
> +    basename = elisp_packages_set[name]['basename']
> +    url = f'https://raw.githubusercontent.com/nix-community/emacs-overlay/{sha}/{location}/{basename}'
> +
> +    log.debug(f'Getting {url}')
> +    tmpfile = urllib.request.urlretrieve(url)[0]

`urlretrieve` is [a legacy interface and might become deprecated at some point in the future][1].  It's better to use something future-proofing.

[1]: https://docs.python.org/3/library/urllib.request.html#legacy-interface
