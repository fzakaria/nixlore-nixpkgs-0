From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] comfyui: init at 0.15.1
Date: Wed, 15 Oct 2025 09:20:10 +0000
Message-ID: <441841.c3405414638@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841#issuecomment-3405414638
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for showing an interest :)

Yeah I'm still playing with it. My gfx1151 machine is still getting crashes which are probably due to other issues but still important to test out.

Also image gen is just more sensitive than workloads like llama-cpp. Various different pieces of hardware need to set various different env vars, especially on AMD right now. I think quite a bit of that is being cleaned up both with our move to ROCm 6.4 and generic targets & also with ROCm 7 but it does make providing a "stable" nixos module a bit tough.

Also part of the testing I'm doing with the module is to ensure the hardening is sufficient but also the ergonomics of using it make sense.
It's important to have this service hardened because it gets to do a lot of work on your GPU but also the module/plugin/custom-nodes systems of these projects are just "arbitrary code".
That sounds pretty scary (and it is) but it's also not hugely different to xyz nodejs project that pulls in 1.3k dependencies.
There was a discussion on the last comfy PR about the dangers of comfy extensions & I'm hoping to mitigate a lot of the issues with service hardening, catch some bits with SAST like `bandit`, and probably more careful review of code changes updates to these modules/nodes combined with only packaging the most popular and more scrutinized modules/nodes.


If you already have a list of usages and or modules that you've used on other platforms, or would plan to use if it worked on NixOS, please LMK.

I think ComfyUI Manager is probably the most used, then maybe ComfyUI-GGUF.
I've wrapped up ComfyUI-GGUF and it works for me. ComfyUI Manager will need a bit more thinking because 80% of it's features wont play nice with NixOS.
Updating comfy in place wouldn't work since we're building it and providing it ReadOnly from the store.
Fetching custom nodes wont also provide the correct dependencies. Maybe it'll manage to fetch them with `uv` and produce a semi-working venv but some things will 100% break and all dependencies should really come from nixpkgs.
If people want to have a more dynamic usage of comfy using `uv` to manage deps a container is what I'd recommend.

Anyway that's a little overview of what I'm thinking about.

For something you can test out immediately there is https://github.com/nixified-ai/flake/
The module I have is based upon some of the other existing modules in nixpkgs like for `llama-cpp` and also bits from nixified-ai so there is some overlap.
I'll probably push the module up to this PR soon even while drafted so it's at least more usable for testing.
