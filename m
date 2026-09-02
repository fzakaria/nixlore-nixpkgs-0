From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] chickenPackages_6: init at 6.0.0
Date: Wed, 02 Sep 2026 08:00:23 +0000
Message-ID: <552047.rc3911984615@nixpkgs.nixlore.dev>
In-Reply-To: <552047.patch.687bbd190232@nixpkgs.nixlore.dev>
References: <552047@nixpkgs.nixlore.dev> <552047.patch.687bbd190232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552047#discussion_r3911984615
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/common/chicken.nix b/pkgs/development/compilers/chicken/common/chicken.nix
> @@ -4,11 +4,22 @@
> [...]
> +  replaceVars,
>    testers,
> +
> +  # Release-specific arguments, supplied by the per-release directory.
> +  version,
> +  hash,
> +  # The egg binary version, which is the name of the egg repository directory
> +  # and the reason each release needs its own package set.

That's not quite accurate either: binary compatibility versions may also change within the same major version (which it did e.g. between 5.0.0 and 5.1.0). A different binary compatibility version merely indicates that you would have to recompile your eggs. Needing separate package sets per major version is mainly due to upstream requiring it this way (e.g. some eggs would have kept working between C5 and C6 without needing any changes) and because major versions may introduce backwards compatibility breaking API changes. Thus, I suggest:


```suggestion
```
