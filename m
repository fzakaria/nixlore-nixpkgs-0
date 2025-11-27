From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Thu, 27 Nov 2025 15:45:00 +0000
Message-ID: <452275.c3586527036@nixpkgs.nixlore.dev>
In-Reply-To: <452275@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#issuecomment-3586527036
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Thanks for the review!  However I've just tried using the proper extension for darwin and apparently the grammars aren't loaded, I don't see any error but the syntax highlighting stops working on darwin. I see [here](https://github.com/helix-editor/helix/blob/24f45746cc68e7c90cd4c43334a756f68986a1be/helix-loader/src/grammar.rs#L15) that the `.so` extension seems used generically for all the `unix` systems.

I may create an issue upstream (or directly a PR) but meanwhile I think I'll just revert the changes here. Perhaps I may add a comment saying why we use `.so` unconditionally.
