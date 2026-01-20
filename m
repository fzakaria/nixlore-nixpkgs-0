From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `update-from-overlay.py`: A cleaner bulk-update script
Date: Tue, 20 Jan 2026 20:10:20 +0000
Message-ID: <473079.rc2709912985@nixpkgs.nixlore.dev>
In-Reply-To: <473079.rc2707017355@nixpkgs.nixlore.dev>
References: <473079@nixpkgs.nixlore.dev> <473079.rc2707017355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473079#discussion_r2709912985
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
> @@ -0,0 +1,203 @@
> [...]
> +
> +    if shutil.which('git'):
> +        log.debug('Grabbing SHA from master tip')
> +        result = subprocess.run(cmdline, capture_output = True, text = True)
> +        sha = result.stdout.split()[0]
> +    else:
> +        log.warning('git command not found')
> +        sha = None

>  --commit should also default to "master", I think.

It would imply resolving arbitrary references, like tags, versions, branches etc. Is this suitable?
