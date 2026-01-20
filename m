From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `update-from-overlay.py`: A cleaner bulk-update script
Date: Tue, 20 Jan 2026 06:46:27 +0000
Message-ID: <473079.rc2706979754@nixpkgs.nixlore.dev>
In-Reply-To: <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
References: <473079@nixpkgs.nixlore.dev> <473079.patch.a96110f1998e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473079#discussion_r2706979754
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
> @@ -0,0 +1,203 @@
> [...]
> +logging.basicConfig(
> +    level=logging.DEBUG,
> +    format='%(asctime)s - %(levelname)s - %(name)s - %(message)s',
> +    datefmt='[%Y-%m-%d %H:%M:%S]'
> +)
> +logger = logging.getLogger('update-from-overlay')
> +
> +def grab_master_sha (log = logger.getChild('grab_master_sha')):

Why not use `%(funcName)s` instead of `getChild`?  Am I missing something?

[1]: https://docs.python.org/3/library/logging.html#logrecord-attributes
