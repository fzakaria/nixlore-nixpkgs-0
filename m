From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `update-from-overlay.py`: A cleaner bulk-update script
Date: Tue, 23 Dec 2025 21:34:14 +0000
Message-ID: <473079.rc2644303117@nixpkgs.nixlore.dev>
In-Reply-To: <473079.rc2642163760@nixpkgs.nixlore.dev>
References: <473079@nixpkgs.nixlore.dev> <473079.rc2642163760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473079#discussion_r2644303117
X-GitHub-Login: AndersonTorres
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

Done. 
I was thinking about doing it next iteration, since this Python script is feature-paired with current Bash ones.
But argparse is easier than I thought initially.
