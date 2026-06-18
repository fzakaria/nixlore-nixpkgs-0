From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: {luaPackages, vimPlugins}.tree-sitter-<lang>: automatically convert to plugin
Date: Thu, 18 Jun 2026 21:19:36 +0000
Message-ID: <532461.c4746221043@nixpkgs.nixlore.dev>
In-Reply-To: <532461@nixpkgs.nixlore.dev>
References: <532461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532461#issuecomment-4746221043
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildNeovimPlugin` could do it at eval time but I would vote for improving the plugin generation instead.
1. it avoids making nixpkgs evaluation even slower 
2. and also might make reading nixpkgs more explicit if plugins reference `vimPlugins.kulala-http-grammar` instead of a `kulala-http-grammar` translated into a vimPlugin by buildNeovimPlugin

If we agree to change the generation, I feel like the nixpkgs python updater is the best location to do it.
luarocks2nix returns a rockspec as a string so we could add a messy regex to retreive the outputs, or find a way to convert a rockspec into a machinereadable format like json. Either by patching luarocks2nix or maybe lux can take a rockspec and output json ?

NB: https://github.com/NixOS/nixpkgs/pull/303927 might solve all issues but at the same time, it didn't feel architecturally elegant to me, but maybe it doesn't matter in the end.
