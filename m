From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monaspace: refactor variants into separate packages
Date: Tue, 21 Oct 2025 20:04:31 +0000
Message-ID: <452315.r3362533101@nixpkgs.nixlore.dev>
In-Reply-To: <452315@nixpkgs.nixlore.dev>
References: <452315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452315#pullrequestreview-3362533101
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I support splitting the various font variants into separate derivations, especially the Nerd Font one, due to its large download size.

That said, there is currently a lot of duplicated code across the derivations that applies equally to all variants (e.g., `meta.longDescription`).

I suggest modeling the implementation after the `nerd-font` package [link](https://github.com/NixOS/nixpkgs/tree/nixos-25.05/pkgs/data/fonts/nerd-fonts). This structure reduces duplication and simplifies maintenance: when an update is needed, instead of modifying multiple files, you only need to update a single file containing the hashes.
