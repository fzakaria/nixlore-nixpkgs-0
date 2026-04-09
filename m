From: "nicdumz" <nicdumz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: fix unit: RequiresMountsFor for stateful directories
Date: Thu, 09 Apr 2026 07:52:03 +0000
Message-ID: <505449.c4212507817@nixpkgs.nixlore.dev>
In-Reply-To: <505449@nixpkgs.nixlore.dev>
References: <505449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505449#issuecomment-4212507817
X-GitHub-Login: nicdumz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is this an obligation of the module

I would say so. If a systemd unit uses a resource, it should declare a dependency on it otherwise systemd cant model things and order things properly.

> I don't recall seeing similar behaviour in other modules which I would expect also require it to address the issue.

I think it's generally something that module writers forget about and I'm currently upstreaming a bunch of patches to help out. I'm not the first one though, https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20RequiresMountsFor&type=code yields about 35 usages

> my gut feeling is that this should be the impermanence solutions obligation.

-1 in the current state of things. For this to work impermanence or preservation would have to patch all nixos modules in their repo and match upstream. Because there is no structured way in nixos modules to declare "this module uses this data path", so downstream users cant patch all modules via an overlay.

But yes, in a world where we have a universal `.persistentPaths` for all modules we could in theory externally patch this. It's just not the world we're in today :-)
