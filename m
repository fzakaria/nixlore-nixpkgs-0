From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make activation scripts scalable by splitting them
Date: Sat, 30 Aug 2025 11:24:21 +0000
Message-ID: <433509.c3239201578@nixpkgs.nixlore.dev>
In-Reply-To: <433509@nixpkgs.nixlore.dev>
References: <433509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433509#issuecomment-3239201578
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-vdp thanks for taking the time to review this PR's motivation. I hope you can get to review the code too :)

Regarding your suggestion, I can understand the request to use systemd to manage users, but I believe this does not relate to the general problem of the global system activation script being too large: the fact that I ran into the problem via agenix is merely an example of how the bug can be triggered.

The root of the problem is that a concatenation of all the user-created scripts gets passed as an environment variable. The solution proposed here does not get rid of the environment variable, but it kicks the can very far down the road.
