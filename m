From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Fri, 24 Oct 2025 08:36:20 +0000
Message-ID: <452275.c3441834827@nixpkgs.nixlore.dev>
In-Reply-To: <452275@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#issuecomment-3441834827
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well for sure it builds and I can run it without errors (and opening a file I get syntax highlighting).
Also
```
$ file /nix/store/46hy5v1plwwxkfr4hkrrz2jy6k9612si-helix-grammars/nix.so
/nix/store/46hy5v1plwwxkfr4hkrrz2jy6k9612si-helix-grammars/nix.so: Mach-O 64-bit dynamically linked shared library arm64
```

Furthermore extracting the runtime directory from the darwin release on the helix Github you can see they also use the `.so` extension, I think they just chose use the `.so` extension everywhere for simplicity? Honestly I'm not super expert about this and I've almost zero development experience on darwin so feel free to correct me.

Moreover I remind that I've started from the upstream grammar derivation [here](https://github.com/helix-editor/helix/blob/master/grammars.nix) which I just found out is derived from the [nixpkgs derivations](https://github.com/NixOS/nixpkgs/blob/fbdd1a7c0bc29af5325e0d7dd70e804a972eb465/pkgs/development/tools/parsing/tree-sitter/grammar.nix). At this point I'm also wondering if I should re-use that derivation providing the exact sources revisions, even if honestly I think I should need to override so many things (those derivations also output the tree-sitter queries that we don't need and all the produced shared objects are named just `parser`) that it's simpler to just write the derivation from scratch as I did.
