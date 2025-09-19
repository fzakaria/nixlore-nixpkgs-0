From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/README: explicitly suggest version specific override interfaces
Date: Fri, 19 Sep 2025 23:26:49 +0000
Message-ID: <444420.c3314169544@nixpkgs.nixlore.dev>
In-Reply-To: <444420@nixpkgs.nixlore.dev>
References: <444420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444420#issuecomment-3314169544
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does my proposal not address your use case, then?

```
{
  …,
  temurin-bin-21,
  jdk_maptool ? temurin-bin-21,
}:

… jdk_maptool …
```

I think some churn in the name is acceptable, here, for the benefits of the uniform approach, and to avoid the confusion of a `jdk` that is not *actually* our `jdk` even in its “primary” form.

> The trouble is that my ‘particular insight’ is negative, not positive. I don't know that MapTool _needs_ `temurin-bin-21`; I just know that it needs a JRE and that `jdk` doesn't cut it. I haven't tested it with GraalVM or Semeru or any other JVMs that Nixpkgs ships, but I support other people trying them out and using them if they like. I selected Temurin because that's what upstream develops against and it works.

This case seems exactly where @wolfgangwalther’s point of “if you are overriding a pinning decision that was made for a reason, it should be clear that you are doing so, and if the situation around that pin changes in the package you should be notified of the ‘semantic merge conflict’ that results so you can decide what to do” is applicable. `pkgs.maptool.override { jdk = pkgs.jdk; }` looks very different to `pkgs.maptool.override { temurin-bin-21 = pkgs.jdk; }` – which in this case seems like a good thing, since the former looks like it should be a harmless no‐op but in fact “breaks your warranty”. If it turns out that there are multiple working JDKs and user demand for a defined API for choice between them, a `jdk_maptool` parameter could be added later to support this flexibility. (Or you could add it now, of course.)

I agree that my opposition also applies to option 3 in https://github.com/NixOS/nixpkgs/issues/404946, and prefer other solutions to the fundamental problem. I would like disjoint override interfaces for public API knobs and arbitrary dependencies, in time. But I think my proposal here is perfectly fine in the meantime and has distinct advantages over the “external overrides of packages that already exist” approach that @wolfgangwalther seeks to deprecate here.

We *do* want to have an approach that doesn’t involve `all-packages.nix`, because `all-packages.nix` is prone to merge conflicts and cannot work with the merge bot – so there will be an incentive to do things in a way that keeps solely to `by-name`, regardless. (It’s true that the only PR adjusting such a pin that that could be merged with the merge bot at present would be one opened by a committer, but carefully expanding this kind of ability to distribute maintenance load to non‐committers is part of why we’ve set up the merge bot and had such a large migration to `by-name`.)
