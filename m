From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl3: fix dynamic loading of vulkan
Date: Sun, 11 Jan 2026 15:53:05 +0000
Message-ID: <479024.c3734867351@nixpkgs.nixlore.dev>
In-Reply-To: <479024@nixpkgs.nixlore.dev>
References: <479024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479024#issuecomment-3734867351
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does SDL3 support Vulkan on macOS? If not, I suppose the dependency here is dead code on Darwin.

[It does](https://github.com/libsdl-org/SDL/blob/90aaa239772d7d9225a0b86b48d2c48ce95f2ce6/include/SDL3/SDL_vulkan.h#L107) though it probably needs additional patching to work with nixpkgs' moltenvk so it's likely dead. While writing this patch I was actually surprised that there is no `vulkanSupport` flag given how many other feature flags are present in the recipe.
