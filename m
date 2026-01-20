From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `update-from-overlay.py`: A cleaner bulk-update script
Date: Tue, 20 Jan 2026 07:35:11 +0000
Message-ID: <473079.rc2707120953@nixpkgs.nixlore.dev>
In-Reply-To: <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
References: <473079@nixpkgs.nixlore.dev> <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473079#discussion_r2707120953
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
> @@ -0,0 +1,203 @@
> [...]
> +        sha = grab_master_sha()
> +    else:
> +        sha = args.commit
> +    datestring = datetime.datetime.today().strftime('%Y-%m-%d')
> +    for name in elisp_packages_set:
> +        fetch_fileset(name, sha)
> +        check_fileset(name)
> +        commit_fileset(name, sha, datestring)

I use a yubikey to sign git commits.  To sign a commit, I need to touch the key.  The UX is slightly better if we move `commit_fileset` to another for loop.
