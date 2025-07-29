From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.eaf: init at 0-unstable-2025-07-26
Date: Tue, 29 Jul 2025 06:15:07 +0000
Message-ID: <426156.rc2238643138@nixpkgs.nixlore.dev>
In-Reply-To: <426156@nixpkgs.nixlore.dev>
References: <426156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426156#discussion_r2238643138
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +    repo = "emacs-application-framework";
> +    rev = "6ff4e0fd24dc014737bee502058860c56cc7d8b2";
> +    hash = "sha256-Tc8VzTMy8Gn0aDkL8Ja0Xh3w7YGjsvJ6YikFCnTGUGw=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace eaf.el \
> +      --replace-fail "\"python3\"" \

Please be more specific.  Currently, there are [two][2] matched `"python3"` but we only want to patch [one][1] of them.

[2]: https://github.com/emacs-eaf/emacs-application-framework/blob/b7d3f90eee680a414925dd5a25f5f97ce6cfe7ce/eaf.el#L1102
[1]: https://github.com/emacs-eaf/emacs-application-framework/blob/b7d3f90eee680a414925dd5a25f5f97ce6cfe7ce/eaf.el#L362C1-L362C105
