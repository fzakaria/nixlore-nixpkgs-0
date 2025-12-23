From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `update-from-overlay.py`: A cleaner bulk-update script
Date: Tue, 23 Dec 2025 14:51:28 +0000
Message-ID: <473079.rc2643458529@nixpkgs.nixlore.dev>
In-Reply-To: <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
References: <473079@nixpkgs.nixlore.dev> <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473079#discussion_r2643458529
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
> @@ -0,0 +1,102 @@
> [...]
> +'''
> +    tree = r.index.write_tree()
> +    parents = [r.head.target]
> +    r.create_commit(ref, author, committer, message, tree, parents)
> +
> +if __name__ == '__main__':
> +    with contextlib.chdir(heredir):
> +        sha = emacsOverlayRepo.get_branch(default_branch).commit.sha

The only usage of 3rd-party dependency `github` is to get the latest commit hash.  Maybe we can avoid that dependency by just using `git ls-remote --branches https://github.com/nix-community/emacs-overlay.git refs/heads/master`?
