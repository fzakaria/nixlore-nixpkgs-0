From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Sun, 10 Aug 2025 10:38:48 +0000
Message-ID: <428076.rc2265223009@nixpkgs.nixlore.dev>
In-Reply-To: <428076.rc2265015148@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev> <428076.rc2265015148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#discussion_r2265223009
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -233,23 +207,6 @@ lib.makeExtensible (
> [...]
> -          attribute = "nix_${major}_${minor}";
> -          nix = self.${attribute};
> -        in
> -        if !self ? ${attribute} then
> -          throw "The minimum supported Nix version is ${minver} (declared in lib/minver.nix), but pkgs.nixVersions.${attribute} does not exist."
> -        else
> -          nix;
> -

> Should this alias to 2.24 as the oldest supported (and packaged) version?

That would change the semantics of this attribute quite a bit. It is documented as "The minimum Nix version supported by Nixpkgs", which is the same as minver. But that's not the case anymore and it's not possible to replicate, because 2.18 is not packaged anymore.

I'd rather remove `.minimum` than change the semantics of it silently.

> It feels slightly out-of-place for us to remove the `nixVersion.miniumum` attribute entirely, without input from the nix team.
> 
> That said, if the nix team are ok with removing the attribute, then I'm fine with it.

Since @Mic92 is involved in this PR, part of the Nix team and hasn't objected, I think we're good.
