From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.arro3-io: fix system libs
Date: Mon, 09 Nov 2026 18:58:32 +0000
Message-ID: <578849.c6748682486@nixpkgs.nixlore.dev>
In-Reply-To: <578849@nixpkgs.nixlore.dev>
References: <578849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578849#issuecomment-6748682486
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This applies the right fixes in the wrong way. The LLM made multiple mistakes:
1. Adding `nativeBuildInputs` AND `buildInputs` to the inputs section of the derivation. They're build hooks, not packages.
2. That bizzare appending of `nativeBuildInputs` to `nativeBuildInputs`.
3. The changes to `python-packages.nix`
