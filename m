From: "MiggL" <MiggL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lessc: prune deps before installing
Date: Fri, 06 Nov 2026 12:55:18 +0000
Message-ID: <576676.c6685303443@nixpkgs.nixlore.dev>
In-Reply-To: <576676@nixpkgs.nixlore.dev>
References: <576676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576676#issuecomment-6685303443
X-GitHub-Login: MiggL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, this is not an issue with less.js.
`less-plugin-clean-css` is not meant to be included when you fetch the npm package `less` _outside of Nix_.

But it's meant to be included in the Nix package, see `pkgs/by-name/le/lessc/plugins/clean-css` in this repository. That folder was created when `nodePackages.less-plugin-clean-css` was removed, and made sure the plugin was included with `lessc`.

As I said in my previous comment, I tested with the parent commit and this commit. Everything else the same.
