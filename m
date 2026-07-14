From: "cakeforcat" <cakeforcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torlink: init at 1.4.1
Date: Tue, 14 Jul 2026 12:38:29 +0000
Message-ID: <537974.c4969225469@nixpkgs.nixlore.dev>
In-Reply-To: <537974@nixpkgs.nixlore.dev>
References: <537974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537974#issuecomment-4969225469
X-GitHub-Login: cakeforcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had a deeper look and libdatachannel is already in nixpkgs? deriving it yourself is definitely an antipattern here. If you need 0.24.5 (0.24.1 is currently checked in) then start by requesting an update to it. 

In general packaging 2 separate derivations into 1 package is not the best idea, but especially if the 1st one is already present in nixpkgs.
 https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs%2Fby-name%2Fli%2Flibdatachannel%2Fpackage.nix

Last thing is it is recommended to squash your package init into 1 commit
