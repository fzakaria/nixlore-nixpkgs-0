From: "TimEnglart" <TimEnglart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karakeep: 0.26.0 -> 0.27.0
Date: Fri, 12 Sep 2025 09:00:37 +0000
Message-ID: <441830.c3284394537@nixpkgs.nixlore.dev>
In-Reply-To: <441830@nixpkgs.nixlore.dev>
References: <441830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441830#issuecomment-3284394537
X-GitHub-Login: TimEnglart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for sorting this update out so fast, I've been keenly waiting for the 0.27.0 release upstream. I have run this on my system and just wanted to confirm if the `start-workers` helper script and and subsequent module's `karakeep-workers` service are still working for you after this update?

I have been getting `ERR_MODULE_NOT_FOUND` issues around different modules for an assortment of imports as I worked through them, mainly around typescript workspace scoping. Some examples being:
- `Cannot find package 'server'`
- `Cannot find package '@karakeep/shared-server'`

I don't have much experience with the project, but I did throw together a commit where I resorted to transpiling the worker into js and running it via node. As it appears typescript is not able to resolve the imports in the script's current state.
 
 https://github.com/TimEnglart/nixpkgs/commit/056d7d0edd7a44dad66b96dc2a91fb97a14e31f5
