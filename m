From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliases: remove old throwing lua and writers aliases
Date: Tue, 02 Dec 2025 12:10:00 +0000
Message-ID: <456468.c3601715617@nixpkgs.nixlore.dev>
In-Reply-To: <456468@nixpkgs.nixlore.dev>
References: <456468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456468#issuecomment-3601715617
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes it was copied from node-packages so I understand the need for deduplication.
The number of aliases is not a good metric, you just need one. The lua ecosystem in nixpkgs is not very mature yet, and lua packages ("rockspec") were not that popular but it's seeing renewed interested due to software like roblox/neovim/rocks.nvim so we can expect more aliases. 

> lib.optionalAttrs config.allowAliases { aliases = throw "abc"; }

I was not familiar with that pattern but it's enough for me to approve this PR. I believe some scripts exist to get rid of old aliases. Does this mean we should keep those aliases in a separate file to help that script ? in which case we might want to keep lua-modules/aliases.nix
