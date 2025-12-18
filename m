From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: drop bundled plugins
Date: Thu, 18 Dec 2025 00:08:22 +0000
Message-ID: <470147.c3667656946@nixpkgs.nixlore.dev>
In-Reply-To: <470147@nixpkgs.nixlore.dev>
References: <470147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470147#issuecomment-3667656946
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The bundled plugins in nixpkgs are kinda a headache to maintain (especially the "special plugins") and are updated very infrequently (along with IDE updates).

If they are hard to maintain, or aren't actively maintained, then I agree they should be dropped.

I did enjoy the convenience of `addPlugins idea [ "ideavim" ]`, but if we can find more maintainable out-of-tree ways to package plugins, such that `addPlugins` remains useful, then I suppose that makes sense.

> Having them outside of nixpkgs allows for much faster updates and makes maintaining the Jetbrains stack in general much easier.

It'd be great if we could actually make it _easier_ to use `addPlugins` on obscure plugins that were never going to make it into nixpkgs?

---

> This does not remove the `addPlugins` function.

Off-topic, but does a separate `plugins.addPlugins` attribute really make the most sense? I wonder if adding a `withPlugins` directly to the the IDE package's passthru attrs would be a cleaner API... 🤔 Internally, this could reference `finalAttrs.finalPackage`.
