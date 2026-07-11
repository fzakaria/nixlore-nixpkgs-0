From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/immichframe: harden and fix tests
Date: Sat, 11 Jul 2026 04:02:44 +0000
Message-ID: <540256.c4942227936@nixpkgs.nixlore.dev>
In-Reply-To: <540256@nixpkgs.nixlore.dev>
References: <540256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540256#issuecomment-4942227936
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there any effort for us (nixos) to do a more systematic approach to hardening? 

I don't think there is, but this is a gap that should be easy to solve. At this point, it should be pretty easy to do some sort of `enableAllHardening` that runs mkDefault on all the systemd hardening options, but results in a completely locked down service by default. Then overrides can be applied to lift certain things. (for instance, we need AF_INET here so immichframe can hit immich).

The main risk here is that we miss a new systemd hardening option, or that one gets added and it breaks the services that opt in. I'd have to do some manpage review of how often that actually happens, though, to decide how maintainable the approach actually is. It's likely not often.
