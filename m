From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `update-from-overlay.py`: A cleaner bulk-update script
Date: Mon, 19 Jan 2026 21:51:41 +0000
Message-ID: <473079.rc2706172724@nixpkgs.nixlore.dev>
In-Reply-To: <473079.rc2703981641@nixpkgs.nixlore.dev>
References: <473079@nixpkgs.nixlore.dev> <473079.rc2703981641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473079#discussion_r2706172724
X-GitHub-Login: AndersonTorres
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

Well, most of them are read-only magic constants.

- `elisp_packages_set` clearly describes the layout of emacs-overlay.
- `heredir` points to physical location of script (it is just the "`SCRIPT_DIR` trick" written in Python)
- `repository` is the Git handle for the repo in `heredir`, while `relative_heredir` is here merely because pygit2 does not deal with absolute file paths
- `logger` is complicated, because basically Python logging is global.

EDIT:

Now that I am reading the code, `relative_heredir` is used only by `commit_fileset`. I will move this variable inside the function.
