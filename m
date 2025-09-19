From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/README: explicitly suggest version specific override interfaces
Date: Fri, 19 Sep 2025 21:09:13 +0000
Message-ID: <444420.c3313810320@nixpkgs.nixlore.dev>
In-Reply-To: <444420@nixpkgs.nixlore.dev>
References: <444420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444420#issuecomment-3313810320
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that the cases where my suggestion is relevant are few, and would essentially be background noise in terms of breaking changes to `.override` interfaces given that *any* change to package dependencies almost invariably breaks those. For instance, I don’t think it makes sense for `maptool` to pin anything other than plain `jdk` if, as you say, it works with the default and you have no particular insight into what the integration decision should be – and in that case, you do not need to define such a parameter at all, and `maptool.override { jdk = …; }` works fine to express “instead of the default Nixpkgs integration decision for packages that want a JDK, pick this other one”. We would only need to change the name where a package explicitly anticipates that multiple variants or versions of a dependency may be freely substituted in as public API offered to users, but where the default integration choice in Nixpkgs is *not* appropriate as a default for that package. Most cases where the latter is true are cases where you *do* want to explicitly encode that there is a limitation on versions that will work – which is in tension (but not complete contradiction) with the first criterion.

I think there are broader improvements to `by-name` that could be made, but that there are complicated trade‐offs and we shouldn’t block this on them. I think that your proposal in https://github.com/NixOS/nixpkgs/issues/404946#issuecomment-3313788175 is a bad trade‐off: it does not help address the biggest pain points of the `by-name` calling interface preventing complete migration, like packages that themselves need to provide multiple versions of *themselves* or complete package scopes, and it violates the locality principle in the same way as `all-packages.nix` overrides. For instance, you no longer have any idea what `foo` is in a `package.nix` that says `{ foo, … }: …` – something that is currently only violated by the `all-package.nix` overrides that this PR recommends against.
