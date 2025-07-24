From: "kubni" <kubni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `hyprsplit`
Date: Thu, 24 Jul 2025 09:10:12 +0000
Message-ID: <427149.c3112677851@nixpkgs.nixlore.dev>
In-Reply-To: <427149@nixpkgs.nixlore.dev>
References: <427149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427149#issuecomment-3112677851
X-GitHub-Login: kubni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I've made a PR upstream to solve the root problem of _current_ build failures (i.e. not the bug mentioned in the OP, but a new one) [shezdy/hyprsplit#56](https://github.com/shezdy/hyprsplit/pull/56)).
> > In the meantime, you can use the following to work around the failure:
> > ```
> > plugins = [
> >   (inputs.hyprsplit.packages.${pkgs.system}.hyprsplit.overrideAttrs {
> >     version = "0.50.0"; # replace with 0.50.1 if applicable
> >     src = pkgs.fetchFromGitHub {
> >       owner = "SeraphimRP";
> >       repo = "hyprsplit";
> >       rev = "31a3d2af34150aa3b5e8957665c887d1d5023504";
> >       hash = "sha256-hI59fDBb9qWj0geif35cRS7l/8EB4E7BloqLUIcTHrk=";
> >     };
> >   })
> > ];
> > ```
> 
> You need this patch because your hyprland flake input is following latest master. Hyprland in nixpkgs is pinned to 0.50.1 which is compatible with hyprsplit 0.50.1.

I have the problem where Hyprland says that hyprsplit's dispatchers don't exist, even though I have both `hyprland` and `hyprsplit` flake inputs pinned to `0.50.1`.

EDIT: When I pin both to `0.49.0` I don't have this problem.
