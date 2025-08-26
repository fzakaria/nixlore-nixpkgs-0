From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: require GitHub handle (enforce via CI)
Date: Tue, 26 Aug 2025 15:43:42 +0000
Message-ID: <437085.c3224736262@nixpkgs.nixlore.dev>
In-Reply-To: <437085@nixpkgs.nixlore.dev>
References: <437085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437085#issuecomment-3224736262
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI currently uses the GitHub **IDs**, then fetches names for these, then pings these names.

I think it's good to keep the ID, because it's an impossible-to-change source of truth. For example I removed an old maintainer in #437078, where the same GitHub name had meanwhile been taken by a different account. We should certainly keep the ID for these cases.

I would like to find a way to keep the names mostly up2date, though, so that we don't need to make 1 API request per maintainer to fetch the right name on every pull request. My first try was #437078 in running the script that is already there, but we probably need to do more than that. With so many maintainers, these will be outdated quickly. Maybe we can fully automate these kinds of updates.
