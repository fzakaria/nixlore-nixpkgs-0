From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nautilus: Add glycin-loaders to wrapper XDG_DATA_DIRS
Date: Mon, 24 Aug 2026 22:53:09 +0000
Message-ID: <555938.r5013329045@nixpkgs.nixlore.dev>
In-Reply-To: <555938@nixpkgs.nixlore.dev>
References: <555938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555938#pullrequestreview-5013329045
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fix!

Consider simply adding `glycin-loaders` to `buildInputs` instead. That should already be sufficient because then [libglycin's setup hook](https://nixos.org/manual/nixpkgs/unstable/#libglycin-hooks) can automatically handle prefixing `XDG_DATA_DIRS` with `${glycin-loaders}/share`.

(And it would also avoid the currently slightly misleading placement of the prefixing as this doesn't have anything to do with thumbnailers in the freedesktop sense.)
