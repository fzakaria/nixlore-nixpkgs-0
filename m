From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Wed, 23 Sep 2026 07:22:12 +0000
Message-ID: <535319.rc4079984650@nixpkgs.nixlore.dev>
In-Reply-To: <535319.rc4079568896@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev> <535319.rc4079568896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#discussion_r4079984650
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec/doc.md b/nixos/modules/services/security/crowdsec/doc.md
> @@ -0,0 +1,10 @@
> +# How to reset `data` and `etc` directories

ooof, I'm still getting a build error:
```
error: builder for '/nix/store/zg5rqdr7nr6mdb9ggy4q1nhscpsc768f-nixos-manual-html.drv' failed with exit code 1;
       last 25 log lines:
       >     - sec-crowdsec-reset
       >
       > This can happen when an identifier was added, renamed, or removed.
       >
       >     Added new content?
       >         $ redirects add-content <identifier> <path>
       >     often:
       >         $ redirects add-content <identifier> index.html
       >
       >     Moved existing content to a different output path?
       >         $ redirects move-content <identifier> <path>
       >
       >     Renamed existing identifiers?
       >         $ redirects rename-identifier <old-identifier> <new-identifier>
       >
       >     Removed content? Redirect to alternatives or relevant release notes.
       >         $ redirects remove-and-redirect <identifier> <target-identifier>
       >
       >     NOTE: Run the right nix-shell to make this command available.
       >         Nixpkgs:
       >         $ nix-shell doc
       >         NixOS:
       >         $ nix-shell nixos/doc/manual
       >
       > NOTE: If your build passes locally and you see this message in CI, you probably need a rebase.
```
but if I execute `nix-shell nixos/doc/manual` then I'm getting
```
error: cannot evaluate a function that has an argument without a value ('pkgs')
       Lix attempted to evaluate a function as a top level expression; in
       this case it must have its arguments supplied either by default
       values, or passed explicitly with '--arg' or '--argstr'. See
       https://docs.lix.systems/manual/lix/stable/language/constructs.html#functions
       at /home/tornax/projects/nixpkgs/nixos/doc/manual/default.nix:2:3:
            1| {
            2|   pkgs,
             |   ^
            3|   options,
```
