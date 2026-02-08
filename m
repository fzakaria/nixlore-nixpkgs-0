From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Sun, 08 Feb 2026 02:22:46 +0000
Message-ID: <479368.c3865968323@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3865968323
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was curious if there was a tool that could manipulate the syntax tree of a given file and I found a project in the nix-community: https://github.com/nix-community/rnix-parser

This could probably be quickly used to convert the nix syntax tree to json, then modify the tree using jq, and then convert the modified json tree back to nix, but implementing the replacement logic in Rust using the rnix-parser library sounds like a better approach.
Maybe https://github.com/01mf02/jaq could be used for that. jaq-core can use other datatypes instead of JSON: https://docs.rs/jaq-core/latest/jaq_core/val/trait.ValT.html
I wonder if it would be difficult to just connect those 2 libraries and have a CLI that can do the same as jq, but edit nix syntax trees instead.
