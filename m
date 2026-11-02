From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Mon, 02 Nov 2026 12:57:43 +0000
Message-ID: <565635.rc4442647291@nixpkgs.nixlore.dev>
In-Reply-To: <565635.rc4440672896@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev> <565635.rc4440672896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#discussion_r4442647291
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.26.nix b/pkgs/development/compilers/go/1.26.nix

i say that's a later problem. very tangential to this pr, but honestly, my thoughts are that this should be part of a generic go builder or setup hook or something like this further down the line. this isn't *really* a property of the compiler in my head and it doesn't make sense to bake it in as one, but it is a function of how we invoke go.

(maybe this would line up with @ethancedwards8's efforts to modularize `buildGoModule` some? similar to extracting out the `fetchGoModules` element that he's working on, it could also make sense to extract some of this functionality combined with some stuff out of `buildGoModule`. the big thing would just be that it has to work for packages which don't use `buildGoModule`, and a setup hook or something could achieve that.)
