From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llama-cpp: upstream and nixpkgs repo inconsistencies
Date: Sat, 16 May 2026 20:50:12 +0000
Message-ID: <518404.c4468078345@nixpkgs.nixlore.dev>
In-Reply-To: <518404@nixpkgs.nixlore.dev>
References: <518404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518404#issuecomment-4468078345
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One way is to define upstream flake by customizing nixpkgs' package as done for neovim's flake https://github.com/nix-community/neovim-nightly-overlay. The repo is a bit complex but it's just a glorified (`neovim-unwrapped.overrideAttrs ...`).

Most of the maintainers of llama-cpp dont seem to use the nix flake looking at the issues I had using it. Maybe a better way for everyone is to remove the upstream flake and move it to a dedicated repo like we did for neovim's flake. This way you dont get limited by maintainers bandwidth that dont care about nix but rather their core software  (as they should).
