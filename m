From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiosqlite: 0.21.0 -> 0.22.1
Date: Wed, 04 Nov 2026 17:37:03 +0000
Message-ID: <582921.c6637578139@nixpkgs.nixlore.dev>
In-Reply-To: <582921@nixpkgs.nixlore.dev>
References: <582921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582921#issuecomment-6637578139
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It `is` needed: hassette calls `Connection.stop()` (src/hassette/utils/aiosqlite_utils.py), which aiosqlite only added in 0.22.0. 0.21.0 has no such method, so relaxing would break at runtime rather than at the dependency check.

This PR targets `staging` because the bump rebuilds 527 packages.
