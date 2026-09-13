From: "HugoMartel" <HugoMartel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Sun, 13 Sep 2026 22:49:40 +0000
Message-ID: <544993.rc4001152035@nixpkgs.nixlore.dev>
In-Reply-To: <544993.rc3989173263@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev> <544993.rc3989173263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#discussion_r4001152035
X-GitHub-Login: HugoMartel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocq-modules/rocqide-server/default.nix b/pkgs/development/rocq-modules/rocqide-server/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    dune runtest -p ${opam-name} -j $NIX_BUILD_CORES
> +    runHook postCheck
> +  '';
> +
> +  createFindlibDestdir = true;
> +  # Override the whole installPhase since useDune=true still uses broken `coq`
> +  # related commands that fail currently
> +  # [/pkgs/build-support/rocq/default.nix#L225]

It is not clear yet to me either. I was indeed thinking about the permalink you linked but I am not 100% convinced.

I only know for sure that if I use the default `installPhase` using the `useDune=true` setting. Building `rocqide-server` will lead to 
```bash
mv: cannot stat '/nix/store/...-rocq9.1-rocqide-server-9.1.1/lib/ocaml/4.14.4/site-lib//coq': No such file or directory
```

Here is the complete build output in case it helps:
```shell
$ nix build .#rocqPackages.rocqide-server
rocqide-server> configure flags: -prefix /nix/store/y8fdiihmpblm9b7ckzpnzrwwn5m94skw-rocq9.1-rocqide-server-9.1.1
rocqide-server> Warning: Cache directories could not be created: Permission denied; disabling
rocqide-server> cache
rocqide-server> Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
rocqide-server> created
rocqide-server> You have OCaml 4.14.4. Good!        
rocqide-server> You have OCamlfind 1.9.8. Good!
rocqide-server> You have native-code compilation. Good!
rocqide-server> You have the Zarith library 1.14 installed. Good!
rocqide-server> 
rocqide-server>   Architecture                : Linux
rocqide-server>   Sys.os_type                 : Unix
rocqide-server>   OCaml version               : 4.14.4
rocqide-server>   OCaml binaries in           : /nix/store/ym2i537w3bvf5kx6pzmp2f0fy3zfgm4a-ocaml-4.14.4/bin/
rocqide-server>   OCaml library in            : /nix/store/ym2i537w3bvf5kx6pzmp2f0fy3zfgm4a-ocaml-4.14.4/lib/ocaml
rocqide-server>   Web browser                 : xdg-open "%s"
rocqide-server>   Rocq web site               : http://rocq-prover.org/
rocqide-server>   Bytecode VM enabled         : true
rocqide-server>   Native Compiler enabled     : no
rocqide-server> 
rocqide-server>   Paths where installation is expected by Rocq Makefile:
rocqide-server>   - Prefix is expected in /nix/store/y8fdiihmpblm9b7ckzpnzrwwn5m94skw-rocq9.1-rocqide-server-9.1.1
rocqide-server>   - the Rocq library is expected in /nix/store/y8fdiihmpblm9b7ckzpnzrwwn5m94skw-rocq9.1-rocqide-server-9.1.1/lib/coq
rocqide-server>   - the Rocqide configuration files is expected in /nix/store/y8fdiihmpblm9b7ckzpnzrwwn5m94skw-rocq9.1-rocqide-server-9.1.1/etc/xdg/coq
rocqide-server>   - the Rocqide data files is expected in /nix/store/y8fdiihmpblm9b7ckzpnzrwwn5m94skw-rocq9.1-rocqide-server-9.1.1/share/coq
rocqide-server>   - the Rocq man pages is expected in /nix/store/y8fdiihmpblm9b7ckzpnzrwwn5m94skw-rocq9.1-rocqide-server-9.1.1/share/man
rocqide-server>   - documentation prefix path for all Rocq packages is expected in /nix/store/y8fdiihmpblm9b7ckzpnzrwwn5m94skw-rocq9.1-rocqide-server-9.1.1/share/doc
rocqide-server> 
rocqide-server> If anything is wrong above, please restart './configure'.
rocqide-server> 
rocqide-server> *Warning* To compile the system for a new architecture
rocqide-server>           don't forget to do a 'make clean' before './configure'.
rocqide-server> Running phase: buildPhase
rocqide-server> Warning: Cache directories could not be created: Permission denied; disabling
rocqide-server> cache
rocqide-server> Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
rocqide-server> created
rocqide-server> Running phase: checkPhase              
rocqide-server> Warning: Cache directories could not be created: Permission denied; disabling
rocqide-server> cache
rocqide-server> Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
rocqide-server> created
rocqide-server> Running phase: installPhase       
rocqide-server> Warning: Cache directories could not be created: Permission denied; disabling
rocqide-server> cache
rocqide-server> Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
rocqide-server> created
rocqide-server> mv: cannot stat '/nix/store/y8fdiihmpblm9b7ckzpnzrwwn5m94skw-rocq9.1-rocqide-server-9.1.1/lib/ocaml/4.14.4/site-lib//coq': No such file or directory
error: builder for '/nix/store/jq7iw9nf7k669b00xlnpyj8a5scrizzg-rocq9.1-rocqide-server-9.1.1.drv' failed with exit code 1;
```
