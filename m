From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elephant: init at 2.19.2, nixos/elephant: init service
Date: Fri, 06 Feb 2026 18:12:42 +0000
Message-ID: <483810.c3861912801@nixpkgs.nixlore.dev>
In-Reply-To: <483810@nixpkgs.nixlore.dev>
References: <483810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483810#issuecomment-3861912801
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was wondering if this could be done in a single package, and it seems so. What do you think about https://github.com/NixOS/nixpkgs/compare/master...adamcstephens:nixpkgs:push-vulornrqnrsy?expand=1 ? I'm not seeing a ton of value in having three packages when this is really a single output. If someone were to customize the providers they'd have to build elephant itself, but that seems to be quicker than even some of the more complex providers, so the cost of bundling in that case isn't as bad.

I favor making the default set of providers as extensive as reasonable. The providers for other package managers that you disable makes sense to me. Ideally most people would be able to use this package without having to customize it, and thus build providers themselves. I don't love enumerating the providers this way, but if we put them as a list argument then overriding would be annoying on its own.
