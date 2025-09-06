From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Sat, 06 Sep 2025 22:11:37 +0000
Message-ID: <433247.c3263250408@nixpkgs.nixlore.dev>
In-Reply-To: <433247@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#issuecomment-3263250408
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> looks like cadquery-ocp-7.8 use the wrong rev of submodule pywrap, there's an additional patches backported from 7.9. I prefer to package cadquery-ocp-7.9 (or use the unstable commit) instead. ~However, as the python binding of occt, cadquery 7.9 might require opencascade-occt 7.9. So we need to bump opencascade-occt version to 7.9 first. Then package cadquery-ocp-7.9.~ cadquery-ocp-7.9 build with occt-7.8.

I didn't want to mess with building 7.9 directly as there may be incompatibilities with build123d—to date, upstream build123d maintains a [tight version spec on its dependencies](https://github.com/gumyr/build123d/blob/790f0eacedcf056cfd46ab9c3945a5a405e6e2e7/pyproject.toml#L38).

Since cadquery-ocp dynamically generates bindings to the underlying library it makes sense that cadquery-ocp 7.9 builds with an underlying OCCT 7.8, but I would be worried about behavioral compatibility across the minor version bump. In fact, since cadquery-ocp vendors the headers of the OCCT version it's designed to build against, it's using the 7.9 interface with the 7.8 library.

Taking a quick look at OCCT, [there don't seem to be changes to method signatures between 7.9.1 and 7.8.1](https://github.com/Open-Cascade-SAS/OCCT/compare/V7_9_1...V7_8_1). Going forward, there are three options that I see:

- Upgrading to cadquery-ocp 7.9 with OCCT 7.8: I personally don't recommend this because cadquery-ocp's version is meant to match the version of the underlying OCCT.
- Upgrading to cadquery-ocp 7.9 with OCCT 7.9: I'd prefer this over the previous option; here the interface matches up and potential future dependents of cadquery-ocp would get the version of the library that they ask for.
- Selectively updating the cadquery-ocp 7.8 build system and using OCCT 7.8: This is 917750fe37f019af61617961437c726b69e2a120. This is the "purest" approach in my mind because it's providing build123d with the cadquery-ocp version that it expects. The drawback is obviously that we have to carry a patch and workaround some build system issues, but these can be dropped when we bump the version.

Let me know if I've missed anything! Also happy to apply patches from you as you explore packaging cadquery-ocp yourself.
