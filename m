From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: herdr-desktop at 0.1.9
Date: Fri, 30 Oct 2026 20:18:18 +0000
Message-ID: <580925.c6532629319@nixpkgs.nixlore.dev>
In-Reply-To: <580925@nixpkgs.nixlore.dev>
References: <580925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580925#issuecomment-6532629319
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I opened #581031 for the same two packages before I saw this one. Testing mine turned up a few things that apply here too:
> 
>     * **`LD_LIBRARY_PATH` leaks into every terminal.** herdr-core passes the app's environment on to every shell it runs; the fish in my Herdr terminal had the wrapper's `LD_LIBRARY_PATH`. I put vulkan-loader, wayland and libGL on the RUNPATH instead, like zed-editor.
> 
>     * **`hc machine add` fails for hosts with the same OS and CPU.** hc copies its own binary there, which only runs where its store paths exist. I patched it to fetch the static release build, as it already does for other CPUs; that worked against a second NixOS host of mine.
> 
>     * **The tests run in the sandbox** with a few fixes. herdr-core 0.1.14 is out.
> 
>     * **Smaller:** the wrapper puts herdr-core in front of PATH, so the app ignores an `hc` the user installed. wgpu can fall back to OpenGL, which needs libGL on the RUNPATH; untested, since upstream only promises Vulkan.
> 
> 
> I'm happy to send these as a PR to your branch, and to co-maintain both packages with you.
> 
> Drafted with Claude Code (Claude Opus 5.5) and reviewed by me.

Sounds great, go ahead!
