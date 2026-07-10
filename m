From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulkan loader should filter out non-nixpkgs libraries
Date: Fri, 10 Jul 2026 19:11:09 +0000
Message-ID: <540302.c4938679133@nixpkgs.nixlore.dev>
In-Reply-To: <540302@nixpkgs.nixlore.dev>
References: <540302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540302#issuecomment-4938679133
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This normally is not a problem because it only keeps those that work on the specific hardware at hand.
However, a user opened https://github.com/nix-community/home-manager/issues/9581 where an attempt to load a Nvidia library from the host system causes a crash.

Are you sure this isn't just an nvidia driver bug? It's not immediately obvious to me that it's necessarily incorrect for a Nix-supplied loader to visit host ICDs/layers. Even if it is, I'd like to see an upstream-friendly design so we don't have to carry a patch forever, and a clear explanation of why e.g. setting `VK_DRIVER_FILES` in the environment is insufficient.
