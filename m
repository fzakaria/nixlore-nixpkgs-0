From: "OlivierNicole" <OlivierNicole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.linol: fix compatibility with yojson 3.0.0
Date: Tue, 30 Jun 2026 13:49:44 +0000
Message-ID: <535238.c4844185715@nixpkgs.nixlore.dev>
In-Reply-To: <535238@nixpkgs.nixlore.dev>
References: <535238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535238#issuecomment-4844185715
X-GitHub-Login: OlivierNicole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to the `dolmen_lsp` patch, I noticed that the fix won’t work with OCaml versions older than 5.3, since on these versions jsonrpc is at a version that uses yojson in a too-constrained way. I added patches to be able to use yojson 3.0.0, and to make it work had to remove the `yojson_2` override in `vs{coq,rocq}-language-server` as well, since they depend on lsp. `nixpkgs-review` now passes.
