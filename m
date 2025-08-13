From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paretosecurity: Add support for declarative linking
Date: Wed, 13 Aug 2025 19:16:21 +0000
Message-ID: <432756.c3185195345@nixpkgs.nixlore.dev>
In-Reply-To: <432756@nixpkgs.nixlore.dev>
References: <432756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432756#issuecomment-3185195345
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think this would really be way better suited as a home-manager module (which can be included into your main NixOS configuration), creating systemd user services for the given user.
> 
> But not everyone uses home-manager?

nixpkgs doesn't have the infrastructure to define something only specific to one user and their config, and so far the solution was to land this code into home-manager.

Running something as the user, but via a global systemd system unit won't fully enter a user session, and not work in some cases (xdg config home decrypted on login etc...).

I still think this should land in home-manager, and for people not wanting to use it to manage this aspect of paretosecurity, they can run `paretosecurity link` imperatively.
