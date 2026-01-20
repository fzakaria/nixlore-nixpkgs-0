From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `update-from-overlay.py`: A cleaner bulk-update script
Date: Tue, 20 Jan 2026 19:52:42 +0000
Message-ID: <473079.rc2709853197@nixpkgs.nixlore.dev>
In-Reply-To: <473079.rc2707112978@nixpkgs.nixlore.dev>
References: <473079@nixpkgs.nixlore.dev> <473079.rc2707112978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473079#discussion_r2709853197
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
> @@ -0,0 +1,203 @@
> [...]
> +        log.debug(f'File {commit_file} modified, committing')
> +        repository.index.add(commit_file)
> +        repository.index.write()
> +        log.debug(f'''Commit message:
> +{message}
> +''')
> +        tree = repository.index.write_tree()
> +        repository.create_commit(ref, author, commiter, message, tree, parents)

`pygit2` does not sign commits by itself, but it allows committing signed blobs. I will test this.
