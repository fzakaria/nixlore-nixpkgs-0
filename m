From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/90] various: replace `types.str` -> `types.path`
Date: Sat, 11 Oct 2025 16:50:32 +0000
Message-ID: <450933.c3393495977@nixpkgs.nixlore.dev>
In-Reply-To: <450933@nixpkgs.nixlore.dev>
References: <450933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450933#issuecomment-3393495977
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `types.path` on sensitive data means that if an option is held wrong in the code, the secret gets leaked right into the store.

I am not sure I understand exactly what you mean here. The intended effect was to have the module system check that the values starts with a `/` and make the types render more nicely in the documentation, letting module users know that the value is intended to be an absolute path. Is the problem that the user now also would be allowed to write nix paths, accidentally including the file into the nix store?
