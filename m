From: "zodman" <zodman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat-matrix-rs: init at 0-unstable-2025-10-09
Date: Fri, 27 Feb 2026 14:22:39 +0000
Message-ID: <491595.c3973220444@nixpkgs.nixlore.dev>
In-Reply-To: <491595@nixpkgs.nixlore.dev>
References: <491595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491595#issuecomment-3973220444
X-GitHub-Login: zodman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thunze, Thanks for the feedback.


I had some trouble shooting.

When it install they had 2 contexts, the paths are correct because from the nix-profile,

`XXXX-store0-weechat-matrix-rust/lib/weechat/plugins/matrix.so`
`XXXX-store1-weechat/lib/weechat/plugins/core.so`

Weechat doesn't automatically see the plugin because it is looking for XXX-store1, not `nix-profile`.

Can I tell Nix, "install these so file in the Weechat store"?
