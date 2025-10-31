From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prefer-remote-fetch: use override instead of knowledge of build helper internals
Date: Fri, 31 Oct 2025 17:56:57 +0000
Message-ID: <457313.c3474204838@nixpkgs.nixlore.dev>
In-Reply-To: <457313@nixpkgs.nixlore.dev>
References: <457313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457313#issuecomment-3474204838
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am wondering if setting `preferLocalBuild` for these is worth it at all… I guess it can save a round‐trip transfer due to the shortcomings of the remote builder protocol. In general I am sceptical of these kinds of heuristic flags that seem to cause trouble for remote builds as often as they help them. (Though this one not as much as `allowSubstitutes`, which is such a poor idea that Nix has a feature specifically to ignore it, and which I believe we should just remove across the tree.)

Edit: Well, no, actually, I don’t think it saves a round‐trip at all, it’s just a choice between uploading and downloading, right? When they’re symmetric it shouldn’t matter, and when they’re asymmetric download is pretty much invariably faster. So the only time you’d want `preferLocalBuild` on fetchers seems to be when you have a connection with fast upload but are using a remote builder that has slow upload. I’d much more often expect the reverse.
