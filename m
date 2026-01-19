From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `update-from-overlay.py`: A cleaner bulk-update script
Date: Mon, 19 Jan 2026 09:44:28 +0000
Message-ID: <473079.rc2704002788@nixpkgs.nixlore.dev>
In-Reply-To: <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
References: <473079@nixpkgs.nixlore.dev> <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473079#discussion_r2704002788
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
> @@ -0,0 +1,202 @@
> [...]
> +
> +    Arguments:
> +    argv -- The argument list; default sys.argv.
> +    """
> +    parser = argparse.ArgumentParser(
> +        prog = argv[0],
> +        description = 'Fetch and commit Elisp package sets from nix-community/emacs-overlay',
> +        epilog = 'NixOS/Nixpkgs'

nitpicking:
What is the motivation for adding this line to `--help` message?  A bit confusing to see `NixOS/Nixpkgs` at the last line:

```
usage: update-from-overlay.py [-h] [--commit COMMIT]

Fetch and commit Elisp package sets from nix-community/emacs-overlay

options:
  -h, --help       show this help message and exit
  --commit COMMIT  Commit to be fetched, in SHA format. If not specified, retrieve the
                   master tip.

NixOS/Nixpkgs
```
