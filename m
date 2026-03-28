From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnetCorePackages.fetchNupkg: use patchcil in avalonia.x11 override and add more libs
Date: Sat, 28 Mar 2026 20:47:09 +0000
Message-ID: <500511.c4148785957@nixpkgs.nixlore.dev>
In-Reply-To: <500511@nixpkgs.nixlore.dev>
References: <500511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500511#issuecomment-4148785957
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think ideally we'd patch it in source if it's a dependency in the app itself, and if it's from a nuget dependency we can do it in overrides. I'd have to look at an example.

I was initially going to apply this on a rewrite of the buildDotnetModule system I had in mind, but given it turned out that I don't have as much energy as I thought, I'm gonna suggest it here instead:

What if instead of running patchcil only on these individual dependencies, we ran it on all dependencies at once after fetching them from nuget? That way we wouldn't need to have `overrides.nix` and users could disable it with a `dontPatchcilDeps` flag or something similar.
I believe this would make package maintainers' lives easier and the `fetchNupkg` system more transparent and less maintenance heavy. Though as mentioned earlier, it seems something else is using libX11 and patchcil didn't catch it (is it outside of the .NET runtime perhaps?)
