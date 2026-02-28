From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `update-from-overlay.py`: A cleaner bulk-update script
Date: Sat, 28 Feb 2026 13:51:55 +0000
Message-ID: <473079.rc2867490130@nixpkgs.nixlore.dev>
In-Reply-To: <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
References: <473079@nixpkgs.nixlore.dev> <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473079#discussion_r2867490130
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
> @@ -0,0 +1,254 @@
> [...]
> +    if result_verify.returncode != 0:
> +        attrs = ', '.join(nix_attrs)
> +        commit_message = f'''{attrs}: Updated at {datestring} (from emacs-overlay)
> +
> +emacs-overlay commit: {sha}
> +'''
> +        cmdline_commit = ['git', 'commit', '--message', commit_message, '--', basename]
> +        result_commit = subprocess.run(cmdline_commit, capture_output = True, text = True)

```suggestion
        result_commit = subprocess.run(cmdline_commit, capture_output = True, text = True, check=True)
```

exit if it fails
