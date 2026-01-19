From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `update-from-overlay.py`: A cleaner bulk-update script
Date: Mon, 19 Jan 2026 09:40:40 +0000
Message-ID: <473079.rc2703989520@nixpkgs.nixlore.dev>
In-Reply-To: <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
References: <473079@nixpkgs.nixlore.dev> <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473079#discussion_r2703989520
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
> @@ -0,0 +1,202 @@
> [...]
> +
> +# External Dependencies:
> +import pygit2
> +
> +heredir = os.path.dirname(os.path.realpath(__file__))
> +r = pygit2.Repository(heredir)
> +# pygit2 uses workdir (the one with .git) as "root" to deal with files.
> +relative_heredir = heredir.removeprefix(r.workdir)

nitpicking:

I think it is better to use [`relative_to`][1] from `pathlib` for path manipulation instead of the string function `removeprefx`.

[1]: https://docs.python.org/3/library/pathlib.html#pathlib.PurePath.relative_to
