From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages: move emcasPackages back to all-packages.nix
Date: Wed, 03 Sep 2025 09:16:48 +0000
Message-ID: <437197.rc2318340432@nixpkgs.nixlore.dev>
In-Reply-To: <437197.rc2302378513@nixpkgs.nixlore.dev>
References: <437197@nixpkgs.nixlore.dev> <437197.rc2302378513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437197#discussion_r2318340432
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

Adding one reply to https://github.com/NixOS/nixpkgs/pull/437197#discussion_r2318193892

> emacsPackages is the public interface

What is your definition of public interface?

By "deprecated alias", I mean users should not ever use `emacsPackages` now.  Two example usage:

```nix
emacs-nox.pkgs.withPackages (epkgs: [ epkgs.magit ])
```

```nix
emacs-pgtk.pkgs.withPackages (epkgs: [ epkgs.magit ])
```

---

Reply to https://github.com/NixOS/nixpkgs/pull/437197#discussion_r2318290686

Now I get your point: there have to be an alias so that elisp packages can be shown in search result.

---

Reply to https://github.com/NixOS/nixpkgs/pull/437197#discussion_r2318309542

Compared to postgresqlPackages, another important fact of elisp packages is that there are about 6k packages.  Adding 4 package set means adding 24k jobs (each platform) to hydra, which I am [not sure][1] the infra team will like.

[1]: https://discourse.nixos.org/t/why-is-emacs-lisp-framework-updates-taking-so-long-to-reach-unstable/47416/10?u=linj
