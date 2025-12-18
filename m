From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: drop bundled plugins
Date: Thu, 18 Dec 2025 16:18:38 +0000
Message-ID: <470147.c3671061557@nixpkgs.nixlore.dev>
In-Reply-To: <470147@nixpkgs.nixlore.dev>
References: <470147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470147#issuecomment-3671061557
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If they are hard to maintain, or aren't actively maintained, then I agree they should be dropped.
> 
> I did enjoy the convenience of `addPlugins idea [ "ideavim" ]`, but if we can find more maintainable out-of-tree ways to package plugins, such that `addPlugins` remains useful, then I suppose that makes sense.
> ...
> It'd be great if we could actually make it _easier_ to use `addPlugins` on obscure plugins that were never going to make it into nixpkgs?

There is https://github.com/nix-community/nix-jetbrains-plugins which I recently moved to nix-community and can pretty much do that for you:

```nix
{
  environment.systemPackages = with nix-jetbrains-plugins.lib."${system}"; [
    # Adds the latest IDEA version with the latest compatible version of "com.intellij.plugins.watcher".
    (buildIdeWithPlugins pkgs.jetbrains "idea" ["com.intellij.plugins.watcher"])
  ];
}
```

It just doesn't have any of the special plugins code, it's just the plugins straight up from the repo. But I have never ran into any plugin that doesn't just work. We could allow contributions over there to allow a similiar "special plugins" logic, but I just fear nobody would maintain it. For the few that need special things, those reportedly always just have worked when installed through the IDE, which IMO is a perfectly fine workaround for the handful of plugins that need it.

> Off-topic, but does a separate `plugins.addPlugins` attribute really make the most sense? I wonder if adding a `withPlugins` directly to the the IDE package's passthru attrs would be a cleaner API... 🤔 Internally, this could reference `finalAttrs.finalPackage`.

True! We should do that in a follow-up PR
