From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: fetch SSH submodules as HTTPS
Date: Sat, 16 Aug 2025 20:22:27 +0000
Message-ID: <433681.c3193888879@nixpkgs.nixlore.dev>
In-Reply-To: <433681@nixpkgs.nixlore.dev>
References: <433681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433681#issuecomment-3193888879
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I agree it would be cleaner to expose git configuration (not sure but this might also enable actually using SSH by configuring a private key so a private repo can be fetched, which might be useful outside nixpkgs) and if that sounds good to you I'll implement it

That sounds good to me!

For passing through secrets like SSH keys, take a look at how `fetchFromGitHub` works with `private = true`: it picks up authentication data from the environment then stores it in the `netrcPhase`.  I expect we'd want to do something similar here in the `preFetch` phase.
