From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timekpr: use dynamic GID instead of hardcoded 2000
Date: Sat, 14 Feb 2026 07:56:52 +0000
Message-ID: <486209.c3901354344@nixpkgs.nixlore.dev>
In-Reply-To: <486209@nixpkgs.nixlore.dev>
References: <486209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486209#issuecomment-3901354344
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do we know if dynamic GID would break things or not?

Anything in particular that you are worried about @Atry ? 

From my end I did bump into this because I had on my systems a group on gid 2000 defined and the hardcoded value from this module did cause trouble. From digging around I found eventually https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/misc/ids.nix and it suggests that there typically is no need to assign a gid for services.

I've not done any particular testing, only installed it in a new machine and tried a few things quickly, there it worked fine. On the machine where I did detect the trouble I noticed that it did stay on 2000 and I had to manually remove the group to have it on a new gid. It seems that nixos is leaving existing setups alone so that nothing would break.
