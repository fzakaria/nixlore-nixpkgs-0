From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livebook: move under beam modules
Date: Thu, 21 Aug 2025 18:34:44 +0000
Message-ID: <435390.c3211681870@nixpkgs.nixlore.dev>
In-Reply-To: <435390@nixpkgs.nixlore.dev>
References: <435390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435390#issuecomment-3211681870
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > allowing for accessing such as beamMinimal27Packages.livebook
> 
> This is perhaps an odd question, but why do we want this? What's the use-case that this enables?

It enables choosing the OTP version to run the livebook under. Technically this is possible today with an override[^1], but an override like this wouldn't be cached by cache.nixos.org. 

We use Elixir extensively at work, and ensuring we use the same version of Elixir and OTP everywhere is important. My initial exploration is that OTP 28 isn't quite ready for production everywhere, and will require another point release at a minimum to fix some bugs, but 28 is now also the default for livebook. Combined with wanting to have consistent versioning in our environment, this means I inevitably will want to choose another version of OTP.

Moving under beam-modules allows for easily choosable OTP versions, with appropriate caching.

[^1]: `pkgs.livebook.override { beamPackages = beamMinimal27Packages; }`
