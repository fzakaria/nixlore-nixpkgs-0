From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sun, 28 Dec 2025 00:40:09 +0000
Message-ID: <461881.r3614475112@nixpkgs.nixlore.dev>
In-Reply-To: <461881@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#pullrequestreview-3614475112
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Regarding the attached decision by the previous steering committee:

> That said, upstream authors of packages are not automatically included in the Nix community just by virtue of their work being packaged in Nixpkgs

> violations of our Code of Conduct by upstream authors who are not community members do not automatically restrict Nixpkgs maintainers' work.

I believe this is an unhelpful distinction to make. Those listed within `meta.maintainers` are not the sole individuals who maintain their particular packages. Nixpkgs maintainers are also by and large a collective volunteer community, we also don't have anyone with security auditing skills on payroll (or really anyone for that matter).

In my opinion, the previous SC didn't include the fact that nixpkgs maintainers are expected to interact/establish some sort of relationship with upstream as part of regular package maintenance. If upstream maintainers expose nixpkgs maintainers to unsafe situations that the nixpkgs maintainers did not agree to, then that is not acceptable. Additionally, I personally am against compartmentalizing community spaces as so, especially since the work of maintaining packages leans more social/investigative than purely technical. 

Regarding PolyMC on other packaging merits:

I am against including PolyMC because it seems to me to duplicate the Prism launcher featureset with the change being to essentially break Microsoft's EULA on the Minecraft video game product.

- https://www.minecraft.net/en-us/eula

> However, you must not distribute anything we've made unless we specifically agree to it. By "distribute anything we've made" what we mean is:
>  
>    -  give copies of our game software or content to anyone else;
>    -  make commercial use of anything we've made;
>    -  try to make money from anything we've made; or
>    -  let other people get access to anything we've made in a way that is unfair or unreasonable.

While the Microsoft EULA is not enforced verbatim on all projects, NixOS is a commercial product and nothing that PolyMC does seems to be the result of reverse-engineering (it downloads the game assets and organizes them into a runnable format, much like if you had authenticated with an account). 

In the derivation builder:
>  You're paying to play on Mojang authenticated servers, singleplayer is free.

This is a false statement, nowhere does Microsoft give you the permission to download and run Minecraft without payment/license (in the form of a Microsoft account). 

---

I am against including PolyMC in-tree, especially how prismlauncher has superseded polymc already.
