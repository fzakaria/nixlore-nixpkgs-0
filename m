From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages: move emcasPackages back to all-packages.nix
Date: Thu, 04 Sep 2025 13:10:23 +0000
Message-ID: <437197.rc2322094224@nixpkgs.nixlore.dev>
In-Reply-To: <437197.rc2302378513@nixpkgs.nixlore.dev>
References: <437197@nixpkgs.nixlore.dev> <437197.rc2302378513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437197#discussion_r2322094224
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -827,7 +827,6 @@ mapAliases {
>    emacsMacport = emacs-macport; # Added 2023-08-10
>    emacsNativeComp = emacs; # Added 2022-06-08
>    emacsWithPackages = throw "'emacsWithPackages' has been renamed to/replaced by 'emacs.pkgs.withPackages'"; # Converted to throw 2024-10-17
> -  emacsPackages = emacs.pkgs; # Added 2025-03-02

> I think removing it or not should be decided by the Emacs team, instead of the CI team.

Absolutely. But since `emacsPackages` was explicitly added to packages-config, I *assumed* that the Emacs team would want to have it search-able? I don't see a reason why that shouldn't be the case.



> The [manual](https://nixos.org/manual/nixpkgs/unstable/#sec-emacs) is also a public interface. Don't you agree?

100%!

> Everybody seeing `emacs.pkgs` in the manual, will use it. They will ignore the `emacsPackages` in the search result 

I'm not sure about that, no.

> Just in case it is not clear, `environment.systemPackages = [ emacsPackages.magit ]` is wrong if you do not choose `emacs` as your Emacs. Currently, `emacs-pgtk` and `emacs-gtk3` are also popular choices.

I see what you mean. Other package sets normally do something like `environment.systemPackages = [ (emacs.withPackages (ps: [ ps.magit ])) ]`. That's because these packages don't really work on their own, and need to be hooked up with their interpreter as "one environment" anyway. I'm surprised that this does not seem to be the case for emacs.

---

I don't think that removing these from the search is a particular good solution either. Surely emacs users want to be able to search these packages, because there is a huge number of them!
