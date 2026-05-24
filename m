From: "Awakened-Redstone" <Awakened-Redstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandora-launcher: init at 5.2.2
Date: Sun, 24 May 2026 02:28:48 +0000
Message-ID: <510425.c4527166319@nixpkgs.nixlore.dev>
In-Reply-To: <510425@nixpkgs.nixlore.dev>
References: <510425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510425#issuecomment-4527166319
X-GitHub-Login: Awakened-Redstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been working at getting the sandbox feature to work in NixOS, but I feel like it could fit as a separate PR due to what it needs to work, and I feel like my current implementation still has room for improvement, and testing.

For the unwrapped package, I've made a patch to add allow passing the store paths for ro bind with a dedicated environment variable, and add LD_LIBRARY_PATHS as an allowed env var.
And the wrapper was changed to include a `writeClosure` for `runtimeLibs ++ runtimePrograms ++ [ pandora-launcher' ]`, with the driver link getting it's store requisites queried at runtime, and everything is packed into a large environment variable that the loader use to add all the ro binds

I also added a modified version of the `makeWrapper`'s addValue function to add the closure paths to the variable, as the wrapper would get extremely large otherwise

I'm not a fan of the closure part, but I don't see a better way for it at the moment.
