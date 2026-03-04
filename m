From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] emacs: improve update-from-overlay.py
Date: Wed, 04 Mar 2026 14:43:47 +0000
Message-ID: <496276.rc2884193320@nixpkgs.nixlore.dev>
In-Reply-To: <496276.patch.555ae74a84d3@nixpkgs.nixlore.dev>
References: <496276@nixpkgs.nixlore.dev> <496276.patch.555ae74a84d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496276#discussion_r2884193320
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py b/pkgs/applications/editors/emacs/elisp-packages/update-from-overlay.py
> @@ -10,245 +14,256 @@
> [...]
> +    basename = emacs_overlay.elisp_packages_set[name]["basename"]
> 
> -    if datestring == None:
> -        datestring = datetime.datetime.today().strftime('%Y-%m-%d')
> -        logger.debug(f'Date string not provided, using {datestring}')
> -    else:
> -        logger.debug(f'Date string was provided: {datestring}')
> +    logging.debug(f"Date string was provided: {datestring}")

With this new PR, the date is always provided by the caller, instead of deduced from current time. So the "was provided" becomes redundant.

```suggestion
    logging.debug(f"Date: {datestring}")
```
