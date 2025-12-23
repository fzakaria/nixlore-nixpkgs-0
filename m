From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `update-from-overlay.py`: A cleaner bulk-update script
Date: Tue, 23 Dec 2025 06:41:10 +0000
Message-ID: <473079.rc2642157633@nixpkgs.nixlore.dev>
In-Reply-To: <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
References: <473079@nixpkgs.nixlore.dev> <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473079#discussion_r2642157633
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
> @@ -0,0 +1,102 @@
> [...]
> +
> +heredir = os.path.dirname(os.path.realpath(__file__))
> +r = pygit2.Repository(heredir)
> +relative_heredir = heredir.removeprefix(r.workdir)
> +
> +default_branch = 'master'
> +g = github.Github()
> +emacsOverlayRepo = g.get_repo('nix-community/emacs-overlay')

```suggestion
emacs-overlay-repo = g.get_repo('nix-community/emacs-overlay')
```
