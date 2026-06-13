From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.0
Date: Sat, 13 Jun 2026 12:39:10 +0000
Message-ID: <512341.c4698542913@nixpkgs.nixlore.dev>
In-Reply-To: <512341@nixpkgs.nixlore.dev>
References: <512341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512341#issuecomment-4698542913
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest keeping the old package as `stalwart_0_15` and changing the default value of `services.stalwart.package` to that old package in this PR. That way the module will keep working and future PRs can update it separately.

 0.16 is the latest release and should get the `stalwart` package without any suffix, while 0.15 is only kept temporarily for backwards compatibility. It would potentially cause breakage for people explicitly referencing the `stalwart` package, but I assume that level of breaking change should be fine within nixos-unstable. We can also add an extra safety check that ensures the current module isn't configured with the wrong package version.

@imincik what do you think, and do you want to update this PR to 0.16.8 or would you prefer someone else opened a new one?
