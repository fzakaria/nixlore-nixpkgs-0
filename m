From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.hiprt: fix build failure
Date: Mon, 26 Oct 2026 14:26:09 +0000
Message-ID: <576039.c6418488745@nixpkgs.nixlore.dev>
In-Reply-To: <576039@nixpkgs.nixlore.dev>
References: <576039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576039#issuecomment-6418488745
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dcunited001 If you have software locally that's using `/opt/rocm` you can have a go at packaging it even if you never contribute that package to nixpkgs. It's perfectly fine to do something like `environment.systemPackages = [ (pkgs.callPackage myRocmThing {}) ]` or create a nix shell that sets the needed envvars for a project. Either one would hook w/e you're doing into nixpkgs updates in a way that would be less surprising.

You can also have a look at have a look at https://github.com/NixOS/nixpkgs/issues/563157. I noticed the hiprt failure doing work there.
