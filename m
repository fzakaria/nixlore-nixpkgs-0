From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name/README: explicitly suggest version specific override interfaces
Date: Fri, 19 Sep 2025 20:49:56 +0000
Message-ID: <444420.c3313766363@nixpkgs.nixlore.dev>
In-Reply-To: <444420@nixpkgs.nixlore.dev>
References: <444420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444420#issuecomment-3313766363
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While it may be that some JREs work better than others, I see that choice as a Nixpkgs integration concern, not as a concern of the specific package. It is an integration concern because the ‘best’ JRE depends on the set of JREs that Nixpkgs makes available — it could even be a JRE provided by a user in an overlay. It is a different situation from a package that only uses API available in `libbar_2` and not `libbar_3`, in that, as the maintainer of the `maptool` package, I don't know what specifically `maptool` requires from the JRE provided to it, and I have just gone with something that seems to work.

It seems like the correct thing to do in this case is to just take a dependency on plain `jdk`. Pinning a specific version should only be done when you *do* have reason to express a preference – especially pinning a very old version.

I do think there is a legitimate use case for “you can give me whatever X you want and I consider this public API, but in lieu of you doing so I will use this specific X that is distinct from the default Nixpkgs X”, although it is not the common case. In that case, I think we should just document a convention for how to name these parameters to not collide with the global X. Say, in this case, `jdk_maptool ? jdk8`, “the `maptool` version of the JDK” (per our conventions, `jdk8` should actually be `jdk_8`, although there is a lot of variance throughout the tree here). Having it in `by-name` still offers better locality, works better with the merge bot, and gets us further along trimming down `all-packages.nix`.
