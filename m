From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages: move emcasPackages back to all-packages.nix
Date: Tue, 26 Aug 2025 23:29:39 +0000
Message-ID: <437197.rc2302378513@nixpkgs.nixlore.dev>
In-Reply-To: <437197.patch.f845fad06e31@nixpkgs.nixlore.dev>
References: <437197@nixpkgs.nixlore.dev> <437197.patch.f845fad06e31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437197#discussion_r2302378513
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -827,7 +827,6 @@ mapAliases {
>    emacsMacport = emacs-macport; # Added 2023-08-10
>    emacsNativeComp = emacs; # Added 2022-06-08
>    emacsWithPackages = throw "'emacsWithPackages' has been renamed to/replaced by 'emacs.pkgs.withPackages'"; # Converted to throw 2024-10-17
> -  emacsPackages = emacs.pkgs; # Added 2025-03-02

Reply to https://github.com/NixOS/nixpkgs/pull/437197#issuecomment-3225233735

> @NixOS/emacs could you elaborate what the current state of emacsPackages is, why it is not being built and what your opinion on this is?

Here is some related history of `emacsPackages`.

1. `emacsPackages` has been deprecated since [2021-01-14][1] by @adisbladis 
1. `emacsPackages` was moved from aliases.nix back to all-packages.nix on [2022-08-24][2] as a quick hack to build `emacsPackages` on hydra by @adisbladis 
1. There was an Emacs version bump fixing CVEs.  That bump would have taken a long time since it had to go through a not-yet-started staging cycle.  To speed up the security version bump of Emacs, I decided not to build `emacsPackages` on hydra to avoid going through a staging cycle and re-add them on hydra after the bump.  So `emacsPackages` was moved back to aliases.nix again on [2025-03-03][3].
1. I tried to re-add `emacsPackages` (`emacs.pkgs`, actually) on hydra **and** keep `emacsPackages` deprecated at the same time on [2025-03-13][4].  I believe my PR will build `emacsPackages` (`emacs.pkgs`, actually) on hydra but it cannot pass CI checks because CI uses a different logic (`release-attrpaths-superset.nix`) to calculate packages to build than hydra.  I do not continue to work on that PR because there is no user complaining about not having cache for `emacsPackages` (`emacs.pkgs`, actually) and not going through staging cycles makes contributor experience much better.

To sum up
- `emacsPackages` is a deprecated alias of `emacs.pkgs` and we want to keep it deprecated and remove it in the future.
- we want `emacsPackages` (`emacs.pkgs`, actually) to appear on search.nixos.org.
- `emacs.pkgs` is not built on hydra for now.  We may decide to build them on hydra in the future, especially if [this issue][5] is fixed.

In addition, it would be great if we can add `emacs.pkgs` to CI's eval check (**and** keep `emacsPackages` deprecated at the same time).  Maybe this will fix the issue that [CI does not request package maintainer's review][6].

[1]: https://github.com/NixOS/nixpkgs/commit/6347f78fd90364bc7dc3d998300b5921ed2b34ee
[2]: https://github.com/NixOS/nixpkgs/commit/3071f2debcb61a7211705325b52569e45af94223
[3]: https://github.com/NixOS/nixpkgs/commit/f613377b44e8d9e725b801d53b511ed55ce65ad5
[4]: https://github.com/NixOS/nixpkgs/pull/389280
[5]: https://github.com/NixOS/nixpkgs/issues/324912
[6]: https://github.com/NixOS/nixpkgs/pull/438289
