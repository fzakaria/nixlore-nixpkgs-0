From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustCrate: parallelize build_bin via Makefile jobserver
Date: Fri, 29 May 2026 05:50:27 +0000
Message-ID: <503809.c4571162678@nixpkgs.nixlore.dev>
In-Reply-To: <503809@nixpkgs.nixlore.dev>
References: <503809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503809#issuecomment-4571162678
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The initial version used [gnu parallel](https://github.com/tvbeat/nixpkgs/commit/4ed52af7eab37ed0770f24d8013fa6099a467ca9), I suppose the rush version would look similar to it.

Then I moved to an approach that includes the make jobserver to emulate cargo as closely as possible. The first version was pure bash (I've lost it somewhere), which looked way too magical compared to the current version, which generates a makefile on the fly.

With this approach, any parallelization under rustc will use the jobserver and obey the NIX_BUILD_CORES set by the nix builder.
