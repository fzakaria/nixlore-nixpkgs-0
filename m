From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] various: remove by-name overrides (part 4)
Date: Mon, 26 Jan 2026 14:01:45 +0000
Message-ID: <483859.c3799768711@nixpkgs.nixlore.dev>
In-Reply-To: <483859@nixpkgs.nixlore.dev>
References: <483859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483859#issuecomment-3799768711
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure I undersrand. What is the point of this?

Currently, packages defined in `pkgs/by-name` can be overridden, with the same name, in `pkgs/top-level/all-packages.nix`. So `pkgs/by-name/fo/foo` can have an all-packages.nix entry like:
```
  foo = callPackage ../by-name/fo/foo {
    bar = bar_2_0;
  };
```

This is problematic: both because it makes the package definition a bit harder to read (because it's not all in one place), and (more importantly IMO) it massively complicates checking the by-name directory in continuous integration. This is making it much much harder to, e.g., add a `pkgs/development/python-modules/by-name` directory, which would allow the merge bot to be used for those packages (which would be a huge win for maintainers (less waiting!) and committers (less work!)).

So we are moving to disallow overriding packages defined in by-name with the same name. This PR is a step towards removing the existing overrides.
