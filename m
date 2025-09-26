From: "ksf" <ksf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] comfyui: init at 0.15.1
Date: Fri, 26 Sep 2025 17:09:49 +0000
Message-ID: <441841.c3339682361@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841#issuecomment-3339682361
X-GitHub-Login: ksf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this won't address the issue of every second custom node assuming that it can write to the installation directory, and on top of it do its own path resolution to do that? It's the ole nix doesn't like packages which want to do package management issue.

Personally I gave up on installing comfy to the store quite a while ago and use a simple devshell to get the right python and a grab-bag of dependencies, set up a venv, and then do everything else the way an excessively python codebase expects things to be done: In my home directory, with everything having write access to the whole repository.

It would make sense to use more python deps from nixos instead of pip though, including managing which torch to install (cuda vs. rocm), the PR as-is contains a lot of legworks that I'm currently doing manually.

Or, differently put: Would it be outside of nixpkgs scope/convention to provide a devshell environment? Even if we bend paths to get custom nodes going in principle, it's going to need a lot of patching because a flurry of upstreams just don't expect things to run from a read-only location, or care a bit about NixOS wanting to to do things in a NixOS way. Comfyui-Manager would be either not supported or we'd need our own implementation, and generally things would always be out of date. That works for giving the whole thing a spin, but not much more.
