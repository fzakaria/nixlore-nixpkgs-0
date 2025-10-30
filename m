From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incus: VM agent isn't currently running (>= 6.17) [incus-agent is not longer available]
Date: Thu, 30 Oct 2025 15:45:53 +0000
Message-ID: <457018.c3468687908@nixpkgs.nixlore.dev>
In-Reply-To: <457018@nixpkgs.nixlore.dev>
References: <457018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457018#issuecomment-3468687908
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't recommend combining with different releases without an understanding of what you're combining. If it was just a package change it may not be a problem, but in this case the module changed too. So you're using the module from stable, but the package is built with the module from unstable in mind. 

It's not a build failure since it's a module configuration issue. In this case the environment variable is missing from incus's service.

Either downgrade back to 6.14 from stable, upgrade your systems to unstable, or review and manually apply the necessary module changes. Your choice, but your current configuration is unsupported as-is.
