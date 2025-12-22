From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nexusmods-app: handle Internet Archive outages and Brotli for `games.json`
Date: Mon, 22 Dec 2025 20:19:26 +0000
Message-ID: <473384.c3684023241@nixpkgs.nixlore.dev>
In-Reply-To: <473384@nixpkgs.nixlore.dev>
References: <473384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473384#issuecomment-3684023241
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative solution to the last commit may be to:

1. Use `im_` instead of `id_`, which provides normalized encoding.
2. Post-process the json to remove the URL rewrites done by `im_`.

If we do this we have a few questions:
- Do we want to do it within the FOD (in `postFetch`)? If so, we need to match the behaviour in the update-script so we can compute the right hash.
- Alternatively, we could wrap the FOD in a normal derivation that does the post-processing.
- Or, we could do the post processing within the nexusmods-app build.

The first option is probably the best of these approaches, if a little harder to implement.
