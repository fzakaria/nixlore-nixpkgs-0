From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npins: remove explicit dependency on nix
Date: Mon, 25 Aug 2025 05:36:06 +0000
Message-ID: <436447.c3218895964@nixpkgs.nixlore.dev>
In-Reply-To: <436447@nixpkgs.nixlore.dev>
References: <436447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436447#issuecomment-3218895964
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure this is the best idea

Just as some packages *don't* depend on Nix, many do:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ni/nixos-option/package.nix
https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ni/nixpkgs-review/package.nix
https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ni/nix-fast-build/package.nix
https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ni/nil/package.nix
https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/vu/vulnix/package.nix

Some of these may be actual requirements on the reference `nix` implementation, due to differences in the features, API, or command output, so it's not like they can all be removed. Generally, this is also explicitly creating a missing dependency...which Isn't Great and comes with all the costs associated with it, like the obvious misreporting of metadata, but also breaking that hermetic seal and a bit of the reproducibility of these packages. The real world effect of this could range from pretty benign stuff like *technically* misleading closure sizes, but also more important things like large performance differences, bugs only appearing in some situations due to the differing implementations, no longer allowing users to change the implementation of Nix used with a specific tool, and outright breaking packages in environments where `$PATH` isn't set **(this one is pretty important for any `nix-shell --pure` invocation!!)**

I can understand why you'd want to do this - which is likely to make it easier to override Nix globally through something like `nix.package` - but I'm really not sure it's the right way. After all, for other multi-versioned interpreters with many dependents (i.e. Python) we don't say "just use what's in the path", we create instances for each version or allow you to wrap everything together in a nice environment. I think that would be a much better option here; and what confuses me a bit is that it appears to have been the direction most other packages were going, with `lixPackageSets.*.nixpkgs-review` or https://github.com/NixOS/nixpkgs/pull/407874 for example

I think it'd be nice for this kind of thing to be better discussed and eventually documented, since there's clearly a lot of interest in making `nix` more of a variable for packages with this PR, `nixForLinking`, etc. Having these different approaches scattered around is kinda unintuitive not just from a packager standpoint, but also as a user who doesn't really know when a `nix` needs to be pulled in on top of another package that uses it, or if a package might pull in a `nix` I don't want and it needs to be explicitly overridden
