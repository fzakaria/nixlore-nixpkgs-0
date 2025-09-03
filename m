From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages: move emcasPackages back to all-packages.nix
Date: Wed, 03 Sep 2025 08:57:05 +0000
Message-ID: <437197.rc2318290686@nixpkgs.nixlore.dev>
In-Reply-To: <437197.rc2302378513@nixpkgs.nixlore.dev>
References: <437197@nixpkgs.nixlore.dev> <437197.rc2302378513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437197#discussion_r2318290686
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

> FYI, it is happening now. They indeed can be searched by `nix-env` and `search.nixos.org`. See https://search.nixos.org/packages?channel=25.05&query=emacsPackages.magit

That's `emacsPackages`, not `emacs.pkgs` - that's a big difference. It doesn't matter that it's mapped to the same thing. The `emacs` attribute in the chain is the problem. Without `emacsPackages`, it would **not** appear in the search, that's what I'm trying to say. You will always need `emacsPackages` - thus it can't be deprecated.

> I do not understand this contradictory sentence. Currently, `emacsPackages` is a deperated alias. And these packages do appear in the search. So undeprecating `emacsPackages` is not the only sensible way.

See above. The missing piece in that sentence is "if we remove `emacsPackages`, they *disappear* from the search".
