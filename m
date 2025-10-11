From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/90] various: replace `types.str` -> `types.path`
Date: Sat, 11 Oct 2025 17:22:11 +0000
Message-ID: <450933.c3393523878@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933#issuecomment-3393523878
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Is the problem that the user now also would be allowed to write nix paths, accidentally including the file into the nix store?

Yes, but it's even worse: this may not be a problem TODAY when you do `toString x`. But if somebody changes this on a refactor to `"${x}"`, you get the copy behavior.

There's `types.pathWith` for the use-case you're describing.
