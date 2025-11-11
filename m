From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosOptionsDoc: remove documentType arg
Date: Tue, 11 Nov 2025 22:55:58 +0000
Message-ID: <460247.rc2516083126@nixpkgs.nixlore.dev>
In-Reply-To: <460247.patch.296801341375@nixpkgs.nixlore.dev>
References: <460247@nixpkgs.nixlore.dev> <460247.patch.296801341375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460247#discussion_r2516083126
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -91,9 +91,7 @@
>    lib,
>    options,
>    transformOptions ? lib.id, # function for additional transformations of the options
> -  documentType ? "appendix",

Removing this will cause "called with unexpected argument" errors for out-of-tree users still using this argument.

I think it would be better to keep the arg for now, but add a `lib.warnIf (args ? documentType)`? That way downstream code won't break immediately, without first encountering a deprecation warning.
