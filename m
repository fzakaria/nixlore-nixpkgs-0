From: "codingcoffee" <codingcoffee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: 3.29.0 -> 3.32.0
Date: Wed, 08 Jul 2026 11:51:58 +0000
Message-ID: <539557.c4914486899@nixpkgs.nixlore.dev>
In-Reply-To: <539557@nixpkgs.nixlore.dev>
References: <539557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539557#issuecomment-4914486899
X-GitHub-Login: codingcoffee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, forgot updating the hashes. Have fixed it and updated the PR.

Sidenote: Unlike 3.29.0 (which nixpkgs builds with vendorHash = null), the 3.32.0 src/runtime tree ships NO committed vendor/ dir, so the vendorHash = null build fails with an inconsistent-modules.txt error. I let buildGoModule vendor from go.mod/go.sum instead (a real vendorHash, no deleteVendor since there is nothing to delete). Dropping `dontConfigure` lets buildGoModule's default configurePhase install the vendored deps before `make` runs.

Also have tested it on my system. Its working perfectly!
