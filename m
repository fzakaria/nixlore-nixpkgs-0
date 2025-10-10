From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/pinned: update
Date: Fri, 10 Oct 2025 07:09:16 +0000
Message-ID: <450451.c3388580476@nixpkgs.nixlore.dev>
In-Reply-To: <450451@nixpkgs.nixlore.dev>
References: <450451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450451#issuecomment-3388580476
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It does make eval slightly slower though, but it should be possible to mitigate by cranking up the `chunkSize` a lot higher.

You can't just raise the chunkSize, because the same is used for the other versions (older Nix, Lix) as well for the comparison test. **Edit**: Although I see that a lot of older versions have been removed by now, so it could be possible to raise the chunkSize somewhat - I'm not sure it will help, though, see below.

Also, we had not seen any improvement in Eval time with higher chunkSize - what makes you believe that this should now be the case?
