From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] chickenPackages.chickenEggs: Preserve version info
Date: Thu, 14 Aug 2025 14:22:12 +0000
Message-ID: <433689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433689
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most eggs in the canonical repository don't declare a `version` property in their `.egg` files. This is because it's provided implicitly when using `chicken-install` to retrieve them. Quoting from [the manual](https://wiki.call-cc.org/man/5/Egg%20specification%20format#version):

> Eggs from remote egg servers are automatically versioned - the version is part of the protocol to retrieve the egg and does not have to be specified in the .egg file.

Since we don't use `chicken-install` to retrieve eggs, this leaves us with a version of "unknown" in most cases, e.g.:

    $ nix-shell -p chickenPackages.chickenEggs.json-abnf chickenPackages.chicken --run chicken-status
    abnf ...................................................... version: unknown
    iset ...................................................... version: unknown
    json-abnf ................................................. version: unknown
    lexgen .................................................... version: unknown
    regex ......................................................... version: 2.0
    srfi-1 .................................................... version: unknown
    srfi-127 .................................................. version: unknown
    srfi-69 ................................................... version: unknown
    utf8 ...................................................... version: unknown

This is usually not an issue unless another egg declares a minimum required version dependency on an egg with missing version info. In this case, `chicken-install` will fill in "0.0.0" as a fallback and the check will fail. This has so far been worked around patches (see e.g. #346004 or #358455).

This patch addresses the root cause by following the documentation's recommendation:

> Eggs installed from local directories (see below) should explicitly specify a version.

To do that, `eggDerivation` now simply always adds the version to the generated `.egg-info` file. This has the added benefit of correcting potentially inconsistent version declarations in `.egg` files. Note that we cannot patch the original `.egg` file because not all released egg versions match [the stricter version format validation which currently applies there](https://bugs.call-cc.org/ticket/1855).

The patch also changes the signature of `eggDerivation` to allow passing in `pname` and `version` instead of `name` to allow for easy access to the egg version. However, for backwards compatibility, the old `name` argument is also still supported.

As a result, the aforementioned overrides are removed again and some additional eggs can be marked as unbroken again.

And finally, this is the output of the above `chicken-status` call with the patch applied:

    $ nix-shell -p chickenPackages.chickenEggs.json-abnf chickenPackages.chicken --run chicken-status
    abnf .......................................................... version: 8.3
    iset .......................................................... version: 2.2
    json-abnf ..................................................... version: 7.0
    lexgen ........................................................ version: 8.2
    regex ......................................................... version: 2.0
    srfi-1 ...................................................... version: 0.5.1
    srfi-127 ...................................................... version: 1.3
    srfi-69 ..................................................... version: 0.4.3
    utf8 ........................................................ version: 3.6.3

Two additional commits are included to fix eggs which were already broken before but showed up in `nixpkgs-review` results because the main patch necessarily touches all eggs.

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `ea3f73b15d5dfcf4df11b2681c04c0b49703c8ed`

---
### `x86_64-linux`

  :fast_forward: 18 packages marked as broken and skipped:

- chickenPackages_5.chickenEggs.allegro
- chickenPackages_5.chickenEggs.canvas-draw
- chickenPackages_5.chickenEggs.coops-utils
- chickenPackages_5.chickenEggs.crypt
- chickenPackages_5.chickenEggs.ephem
- chickenPackages_5.chickenEggs.hypergiant
- chickenPackages_5.chickenEggs.iup
- chickenPackages_5.chickenEggs.kiwi
- chickenPackages_5.chickenEggs.lmdb-ht
- chickenPackages_5.chickenEggs.mpi
- chickenPackages_5.chickenEggs.pseudo-meta-egg-info
- chickenPackages_5.chickenEggs.pyffi
- chickenPackages_5.chickenEggs.qt-light
- chickenPackages_5.chickenEggs.qwiki
- chickenPackages_5.chickenEggs.sundials
- chickenPackages_5.chickenEggs.svn-client
- chickenPackages_5.chickenEggs.svnwiki2html
- chickenPackages_5.chickenEggs.tokyocabinet

  :white_check_mark: 570 packages built:

- chickenPackages_5.chickenEggs.F-operator
- chickenPackages_5.chickenEggs.abnf
- chickenPackages_5.chickenEggs.accents-substitute
- chickenPackages_5.chickenEggs.acetone
- chickenPackages_5.chickenEggs.address-info
- chickenPackages_5.chickenEggs.advice
- chickenPackages_5.chickenEggs.aes
- chickenPackages_5.chickenEggs.agrep
- chickenPackages_5.chickenEggs.alist-lib
- chickenPackages_5.chickenEggs.amb
- chickenPackages_5.chickenEggs.amqp
- chickenPackages_5.chickenEggs.anaphora
- chickenPackages_5.chickenEggs.ansi-escape-sequences
- chickenPackages_5.chickenEggs.apropos
- chickenPackages_5.chickenEggs.arcadedb
- chickenPackages_5.chickenEggs.args
- chickenPackages_5.chickenEggs.arrays
- chickenPackages_5.chickenEggs.atom
- chickenPackages_5.chickenEggs.autocompile
- chickenPackages_5.chickenEggs.awful
- chickenPackages_5.chickenEggs.awful-main
- chickenPackages_5.chickenEggs.awful-path-matchers
- chickenPackages_5.chickenEggs.awful-postgresql
- chickenPackages_5.chickenEggs.awful-salmonella-tar
- chickenPackages_5.chickenEggs.awful-sql-de-lite
- chickenPackages_5.chickenEggs.awful-sqlite3
- chickenPackages_5.chickenEggs.awful-sse
- chickenPackages_5.chickenEggs.awful-ssl
- chickenPackages_5.chickenEggs.awful-static-pages
- chickenPackages_5.chickenEggs.base64
- chickenPackages_5.chickenEggs.beaker
- chickenPackages_5.chickenEggs.begin-syntax
- chickenPackages_5.chickenEggs.bencode
- chickenPackages_5.chickenEggs.big-chicken
- chickenPackages_5.chickenEggs.biglists
- chickenPackages_5.chickenEggs.binary-heap
- chickenPackages_5.chickenEggs.binary-search
- chickenPackages_5.chickenEggs.bind
- chickenPackages_5.chickenEggs.bindings
- chickenPackages_5.chickenEggs.bitstring
- chickenPackages_5.chickenEggs.bitwise-utils
- chickenPackages_5.chickenEggs.blas
- chickenPackages_5.chickenEggs.blob-utils
- chickenPackages_5.chickenEggs.bloom-filter
- chickenPackages_5.chickenEggs.blosc
- chickenPackages_5.chickenEggs.botan
- chickenPackages_5.chickenEggs.box
- chickenPackages_5.chickenEggs.breadcrumbs
- chickenPackages_5.chickenEggs.breadline
- chickenPackages_5.chickenEggs.brev
- chickenPackages_5.chickenEggs.brev-separate
- chickenPackages_5.chickenEggs.byte-blob
- chickenPackages_5.chickenEggs.cairo
- chickenPackages_5.chickenEggs.call-table-generics
- chickenPackages_5.chickenEggs.callable-data-structures
- chickenPackages_5.chickenEggs.callable-sequences
- chickenPackages_5.chickenEggs.chalk
- chickenPackages_5.chickenEggs.char-set-literals
- chickenPackages_5.chickenEggs.check-errors
- chickenPackages_5.chickenEggs.checks
- chickenPackages_5.chickenEggs.chibi-generic
- chickenPackages_5.chickenEggs.chickadee
- chickenPackages_5.chickenEggs.chicken-belt
- chickenPackages_5.chickenEggs.chicken-doc
- chickenPackages_5.chickenEggs.chicken-doc-admin
- chickenPackages_5.chickenEggs.chicken-doc-html
- chickenPackages_5.chickenEggs.chicken-update
- chickenPackages_5.chickenEggs.cis
- chickenPackages_5.chickenEggs.cjson
- chickenPackages_5.chickenEggs.ck-macros
- chickenPackages_5.chickenEggs.clojurian
- chickenPackages_5.chickenEggs.cluckcheck
- chickenPackages_5.chickenEggs.clucker
- chickenPackages_5.chickenEggs.cmark
- chickenPackages_5.chickenEggs.coin-change
- chickenPackages_5.chickenEggs.color
- chickenPackages_5.chickenEggs.colorize
- chickenPackages_5.chickenEggs.combinators
- chickenPackages_5.chickenEggs.comic-snarfer
- chickenPackages_5.chickenEggs.commands
- chickenPackages_5.chickenEggs.comparse
- chickenPackages_5.chickenEggs.compile-file
- chickenPackages_5.chickenEggs.concurrent-native-callbacks
- chickenPackages_5.chickenEggs.condition-utils
- chickenPackages_5.chickenEggs.continuations
- chickenPackages_5.chickenEggs.coops
- chickenPackages_5.chickenEggs.crc
- chickenPackages_5.chickenEggs.crypto-tools
- chickenPackages_5.chickenEggs.csm
- chickenPackages_5.chickenEggs.cst
- chickenPackages_5.chickenEggs.csv-abnf
- chickenPackages_5.chickenEggs.daemon
- chickenPackages_5.chickenEggs.dataframe
- chickenPackages_5.chickenEggs.datatype
- chickenPackages_5.chickenEggs.dbus
- chickenPackages_5.chickenEggs.debugger-protocol
- chickenPackages_5.chickenEggs.define-er-syntax
- chickenPackages_5.chickenEggs.define-options
- chickenPackages_5.chickenEggs.define-record-and-printer
- chickenPackages_5.chickenEggs.defstruct
- chickenPackages_5.chickenEggs.digraph
- chickenPackages_5.chickenEggs.directory-utils
- chickenPackages_5.chickenEggs.disjoint-set
- chickenPackages_5.chickenEggs.doctype
- chickenPackages_5.chickenEggs.dollar
- chickenPackages_5.chickenEggs.dot-locking
- chickenPackages_5.chickenEggs.dotted-lambdas
- chickenPackages_5.chickenEggs.dust
- chickenPackages_5.chickenEggs.dwim-sort
- chickenPackages_5.chickenEggs.dyn-vector
- chickenPackages_5.chickenEggs.dynamic-import
- chickenPackages_5.chickenEggs.edn
- chickenPackages_5.chickenEggs.edward
- chickenPackages_5.chickenEggs.egg-tarballs
- chickenPackages_5.chickenEggs.elliptic-curves
- chickenPackages_5.chickenEggs.endian-blob
- chickenPackages_5.chickenEggs.endian-port
- chickenPackages_5.chickenEggs.envsubst
- chickenPackages_5.chickenEggs.epoxy
- chickenPackages_5.chickenEggs.error-utils
- chickenPackages_5.chickenEggs.ersatz
- chickenPackages_5.chickenEggs.espeak
- chickenPackages_5.chickenEggs.estraier-client
- chickenPackages_5.chickenEggs.exif
- chickenPackages_5.chickenEggs.expand-full
- chickenPackages_5.chickenEggs.expat
- chickenPackages_5.chickenEggs.ezd
- chickenPackages_5.chickenEggs.ezxdisp
- chickenPackages_5.chickenEggs.fancypants
- chickenPackages_5.chickenEggs.fast-generic
- chickenPackages_5.chickenEggs.fcp
- chickenPackages_5.chickenEggs.feature-test
- chickenPackages_5.chickenEggs.filepath
- chickenPackages_5.chickenEggs.fix-me-now
- chickenPackages_5.chickenEggs.fmt
- chickenPackages_5.chickenEggs.foof-loop
- chickenPackages_5.chickenEggs.forcible
- chickenPackages_5.chickenEggs.foreigners
- chickenPackages_5.chickenEggs.format
- chickenPackages_5.chickenEggs.fp-utils
- chickenPackages_5.chickenEggs.freetype
- chickenPackages_5.chickenEggs.ftl
- chickenPackages_5.chickenEggs.fuse
- chickenPackages_5.chickenEggs.fx-utils
- chickenPackages_5.chickenEggs.gemini
- chickenPackages_5.chickenEggs.gemini-client
- chickenPackages_5.chickenEggs.geminih
- chickenPackages_5.chickenEggs.gemrefinder
- chickenPackages_5.chickenEggs.genann
- chickenPackages_5.chickenEggs.generalized-arrays
- chickenPackages_5.chickenEggs.generics
- chickenPackages_5.chickenEggs.geo-utils
- chickenPackages_5.chickenEggs.getopt-long
- chickenPackages_5.chickenEggs.getopt-utils
- chickenPackages_5.chickenEggs.git
- chickenPackages_5.chickenEggs.gl-math
- chickenPackages_5.chickenEggs.gl-type
- chickenPackages_5.chickenEggs.gl-utils
- chickenPackages_5.chickenEggs.glfw3
- chickenPackages_5.chickenEggs.glls
- chickenPackages_5.chickenEggs.gmi
- chickenPackages_5.chickenEggs.gnuplot-pipe
- chickenPackages_5.chickenEggs.gochan
- chickenPackages_5.chickenEggs.graph-bfs
- chickenPackages_5.chickenEggs.graph-cycles
- chickenPackages_5.chickenEggs.graph-dfs
- chickenPackages_5.chickenEggs.graph-scc
- chickenPackages_5.chickenEggs.graph-separators
- chickenPackages_5.chickenEggs.gtk-server
- chickenPackages_5.chickenEggs.hahn
- chickenPackages_5.chickenEggs.hash-trie
- chickenPackages_5.chickenEggs.heap-o-rama
- chickenPackages_5.chickenEggs.henrietta
- chickenPackages_5.chickenEggs.henrietta-cache
- chickenPackages_5.chickenEggs.henrietta-cache-git
- chickenPackages_5.chickenEggs.hmac
- chickenPackages_5.chickenEggs.holes
- chickenPackages_5.chickenEggs.hopefully
- chickenPackages_5.chickenEggs.html-parser
- chickenPackages_5.chickenEggs.http-client
- chickenPackages_5.chickenEggs.http-session
- chickenPackages_5.chickenEggs.hyde
- chickenPackages_5.chickenEggs.hyperscene
- chickenPackages_5.chickenEggs.iconv
- chickenPackages_5.chickenEggs.icu
- chickenPackages_5.chickenEggs.image-dimensions
- chickenPackages_5.chickenEggs.imlib2
- chickenPackages_5.chickenEggs.inotify
- chickenPackages_5.chickenEggs.input-parse
- chickenPackages_5.chickenEggs.intarweb
- chickenPackages_5.chickenEggs.integer-map
- chickenPackages_5.chickenEggs.interfaces
- chickenPackages_5.chickenEggs.internet-message
- chickenPackages_5.chickenEggs.introspect
- chickenPackages_5.chickenEggs.ioctl
- chickenPackages_5.chickenEggs.ipfs
- chickenPackages_5.chickenEggs.irc
- chickenPackages_5.chickenEggs.isaac
- chickenPackages_5.chickenEggs.iset
- chickenPackages_5.chickenEggs.iterators
- chickenPackages_5.chickenEggs.jsmin
- chickenPackages_5.chickenEggs.json
- chickenPackages_5.chickenEggs.json-abnf
- chickenPackages_5.chickenEggs.json-rpc
- chickenPackages_5.chickenEggs.json-utils
- chickenPackages_5.chickenEggs.kd-tree
- chickenPackages_5.chickenEggs.lalr
- chickenPackages_5.chickenEggs.latch
- chickenPackages_5.chickenEggs.lay
- chickenPackages_5.chickenEggs.lazy-ffi
- chickenPackages_5.chickenEggs.lazy-seq
- chickenPackages_5.chickenEggs.ldif-sexpr
- chickenPackages_5.chickenEggs.leveldb
- chickenPackages_5.chickenEggs.levenshtein
- chickenPackages_5.chickenEggs.lexgen
- chickenPackages_5.chickenEggs.linenoise
- chickenPackages_5.chickenEggs.list-comprehensions
- chickenPackages_5.chickenEggs.list-utils
- chickenPackages_5.chickenEggs.live-define
- chickenPackages_5.chickenEggs.llrb-syntax
- chickenPackages_5.chickenEggs.llrb-tree
- chickenPackages_5.chickenEggs.lmdb
- chickenPackages_5.chickenEggs.locale
- chickenPackages_5.chickenEggs.locals
- chickenPackages_5.chickenEggs.loop
- chickenPackages_5.chickenEggs.lowdown
- chickenPackages_5.chickenEggs.lsp-server
- chickenPackages_5.chickenEggs.macaw
- chickenPackages_5.chickenEggs.magic
- chickenPackages_5.chickenEggs.magic-pipes
- chickenPackages_5.chickenEggs.mailbox
- chickenPackages_5.chickenEggs.make
- chickenPackages_5.chickenEggs.make-tests
- chickenPackages_5.chickenEggs.manual-labor
- chickenPackages_5.chickenEggs.markdown-svnwiki
- chickenPackages_5.chickenEggs.match-generics
- chickenPackages_5.chickenEggs.matchable
- chickenPackages_5.chickenEggs.math
- chickenPackages_5.chickenEggs.math-utils
- chickenPackages_5.chickenEggs.mathh
- chickenPackages_5.chickenEggs.matrico
- chickenPackages_5.chickenEggs.md2
- chickenPackages_5.chickenEggs.md5
- chickenPackages_5.chickenEggs.mdh
- chickenPackages_5.chickenEggs.medea
- chickenPackages_5.chickenEggs.memcached
- chickenPackages_5.chickenEggs.memoize
- chickenPackages_5.chickenEggs.memory-mapped-files
- chickenPackages_5.chickenEggs.message-digest
- chickenPackages_5.chickenEggs.message-digest-primitive
- chickenPackages_5.chickenEggs.message-digest-type
- chickenPackages_5.chickenEggs.message-digest-utils
- chickenPackages_5.chickenEggs.messages
- chickenPackages_5.chickenEggs.micro-benchmark
- chickenPackages_5.chickenEggs.micro-stats
- chickenPackages_5.chickenEggs.mini-kanren
- chickenPackages_5.chickenEggs.minissh
- chickenPackages_5.chickenEggs.miscmacros
- chickenPackages_5.chickenEggs.mistie
- chickenPackages_5.chickenEggs.modular-arithmetic
- chickenPackages_5.chickenEggs.module-declarations
- chickenPackages_5.chickenEggs.monad
- chickenPackages_5.chickenEggs.monocypher
- chickenPackages_5.chickenEggs.moremacros
- chickenPackages_5.chickenEggs.mosquitto
- chickenPackages_5.chickenEggs.mpd-client
- chickenPackages_5.chickenEggs.msgpack
- chickenPackages_5.chickenEggs.multipart-form-data
- chickenPackages_5.chickenEggs.nanomsg
- chickenPackages_5.chickenEggs.nanosleep
- chickenPackages_5.chickenEggs.natural-sort
- chickenPackages_5.chickenEggs.ncurses
- chickenPackages_5.chickenEggs.noise
- chickenPackages_5.chickenEggs.npdiff
- chickenPackages_5.chickenEggs.nrepl
- chickenPackages_5.chickenEggs.number-limits
- chickenPackages_5.chickenEggs.oauth
- chickenPackages_5.chickenEggs.object-evict
- chickenPackages_5.chickenEggs.opencl
- chickenPackages_5.chickenEggs.opengl
- chickenPackages_5.chickenEggs.openssl
- chickenPackages_5.chickenEggs.operations
- chickenPackages_5.chickenEggs.optimism
- chickenPackages_5.chickenEggs.packrat
- chickenPackages_5.chickenEggs.pandoc
- chickenPackages_5.chickenEggs.parley
- chickenPackages_5.chickenEggs.pastiche
- chickenPackages_5.chickenEggs.patch
- chickenPackages_5.chickenEggs.pathname-expand
- chickenPackages_5.chickenEggs.pbkdf2
- chickenPackages_5.chickenEggs.pdf
- chickenPackages_5.chickenEggs.pigeon-hole
- chickenPackages_5.chickenEggs.pipes
- chickenPackages_5.chickenEggs.pkg-config
- chickenPackages_5.chickenEggs.plot
- chickenPackages_5.chickenEggs.posix-groups
- chickenPackages_5.chickenEggs.posix-mq
- chickenPackages_5.chickenEggs.posix-regex
- chickenPackages_5.chickenEggs.posix-shm
- chickenPackages_5.chickenEggs.posix-utils
- chickenPackages_5.chickenEggs.postgresql
- chickenPackages_5.chickenEggs.poule
- chickenPackages_5.chickenEggs.prefixes
- chickenPackages_5.chickenEggs.premodules
- chickenPackages_5.chickenEggs.preserve
- chickenPackages_5.chickenEggs.procedural-macros
- chickenPackages_5.chickenEggs.procedure-decoration
- chickenPackages_5.chickenEggs.prometheus
- chickenPackages_5.chickenEggs.protobj
- chickenPackages_5.chickenEggs.protobuf
- chickenPackages_5.chickenEggs.pseudolists
- chickenPackages_5.chickenEggs.pstk
- chickenPackages_5.chickenEggs.pthreads
- chickenPackages_5.chickenEggs.pwdb
- chickenPackages_5.chickenEggs.quasiwalk
- chickenPackages_5.chickenEggs.queues
- chickenPackages_5.chickenEggs.r6rs-bytevectors
- chickenPackages_5.chickenEggs.r7rs
- chickenPackages_5.chickenEggs.r7rs-tools
- chickenPackages_5.chickenEggs.rabbit
- chickenPackages_5.chickenEggs.random-mtzig
- chickenPackages_5.chickenEggs.rb-tree
- chickenPackages_5.chickenEggs.rbf
- chickenPackages_5.chickenEggs.record-variants
- chickenPackages_5.chickenEggs.records
- chickenPackages_5.chickenEggs.redis
- chickenPackages_5.chickenEggs.regex
- chickenPackages_5.chickenEggs.regex-case
- chickenPackages_5.chickenEggs.remote-mailbox
- chickenPackages_5.chickenEggs.rest-bind
- chickenPackages_5.chickenEggs.rfc3339
- chickenPackages_5.chickenEggs.ripemd
- chickenPackages_5.chickenEggs.rlimit
- chickenPackages_5.chickenEggs.rocksdb
- chickenPackages_5.chickenEggs.rope
- chickenPackages_5.chickenEggs.rss
- chickenPackages_5.chickenEggs.s11n
- chickenPackages_5.chickenEggs.s48-modules
- chickenPackages_5.chickenEggs.s9fes-char-graphics
- chickenPackages_5.chickenEggs.salmonella
- chickenPackages_5.chickenEggs.salmonella-diff
- chickenPackages_5.chickenEggs.salmonella-feeds
- chickenPackages_5.chickenEggs.salmonella-html-report
- chickenPackages_5.chickenEggs.salt
- chickenPackages_5.chickenEggs.sandbox
- chickenPackages_5.chickenEggs.scan-input-lines
- chickenPackages_5.chickenEggs.schematic
- chickenPackages_5.chickenEggs.scheme-indent
- chickenPackages_5.chickenEggs.scheme2c-compatibility
- chickenPackages_5.chickenEggs.scm2wiki
- chickenPackages_5.chickenEggs.scmfmt
- chickenPackages_5.chickenEggs.scsh-process
- chickenPackages_5.chickenEggs.scss
- chickenPackages_5.chickenEggs.sdl-base
- chickenPackages_5.chickenEggs.sdl2
- chickenPackages_5.chickenEggs.sdl2-image
- chickenPackages_5.chickenEggs.sdl2-ttf
- chickenPackages_5.chickenEggs.semantic-version
- chickenPackages_5.chickenEggs.sendfile
- chickenPackages_5.chickenEggs.sequences
- chickenPackages_5.chickenEggs.sequences-utils
- chickenPackages_5.chickenEggs.server-test
- chickenPackages_5.chickenEggs.sexp-diff
- chickenPackages_5.chickenEggs.sexpc
- chickenPackages_5.chickenEggs.sha1
- chickenPackages_5.chickenEggs.sha2
- chickenPackages_5.chickenEggs.shell
- chickenPackages_5.chickenEggs.shen
- chickenPackages_5.chickenEggs.silex
- chickenPackages_5.chickenEggs.simple-binds
- chickenPackages_5.chickenEggs.simple-cells
- chickenPackages_5.chickenEggs.simple-contracts
- chickenPackages_5.chickenEggs.simple-exceptions
- chickenPackages_5.chickenEggs.simple-logger
- chickenPackages_5.chickenEggs.simple-loops
- chickenPackages_5.chickenEggs.simple-md5
- chickenPackages_5.chickenEggs.simple-sequences
- chickenPackages_5.chickenEggs.simple-sha1
- chickenPackages_5.chickenEggs.simple-tests
- chickenPackages_5.chickenEggs.simple-timer
- chickenPackages_5.chickenEggs.siphash
- chickenPackages_5.chickenEggs.skiplists
- chickenPackages_5.chickenEggs.slib-arraymap
- chickenPackages_5.chickenEggs.slib-charplot
- chickenPackages_5.chickenEggs.slib-compat
- chickenPackages_5.chickenEggs.slib-wt-tree
- chickenPackages_5.chickenEggs.slice
- chickenPackages_5.chickenEggs.smtp
- chickenPackages_5.chickenEggs.snowtar
- chickenPackages_5.chickenEggs.socket
- chickenPackages_5.chickenEggs.soil
- chickenPackages_5.chickenEggs.sourcehut
- chickenPackages_5.chickenEggs.sparse-vectors
- chickenPackages_5.chickenEggs.spiffy
- chickenPackages_5.chickenEggs.spiffy-cgi-handlers
- chickenPackages_5.chickenEggs.spiffy-cookies
- chickenPackages_5.chickenEggs.spiffy-directory-listing
- chickenPackages_5.chickenEggs.spiffy-request-vars
- chickenPackages_5.chickenEggs.spiffy-sexpr-log
- chickenPackages_5.chickenEggs.spiffy-uri-match
- chickenPackages_5.chickenEggs.spock
- chickenPackages_5.chickenEggs.sq
- chickenPackages_5.chickenEggs.sql-de-lite
- chickenPackages_5.chickenEggs.sql-null
- chickenPackages_5.chickenEggs.sqlite3
- chickenPackages_5.chickenEggs.sqlite3pth
- chickenPackages_5.chickenEggs.srfi-1
- chickenPackages_5.chickenEggs.srfi-101
- chickenPackages_5.chickenEggs.srfi-105
- chickenPackages_5.chickenEggs.srfi-111
- chickenPackages_5.chickenEggs.srfi-113
- chickenPackages_5.chickenEggs.srfi-115
- chickenPackages_5.chickenEggs.srfi-116
- chickenPackages_5.chickenEggs.srfi-117
- chickenPackages_5.chickenEggs.srfi-121
- chickenPackages_5.chickenEggs.srfi-123
- chickenPackages_5.chickenEggs.srfi-127
- chickenPackages_5.chickenEggs.srfi-128
- chickenPackages_5.chickenEggs.srfi-13
- chickenPackages_5.chickenEggs.srfi-130
- chickenPackages_5.chickenEggs.srfi-132
- chickenPackages_5.chickenEggs.srfi-133
- chickenPackages_5.chickenEggs.srfi-134
- chickenPackages_5.chickenEggs.srfi-135
- chickenPackages_5.chickenEggs.srfi-137
- chickenPackages_5.chickenEggs.srfi-14
- chickenPackages_5.chickenEggs.srfi-141
- chickenPackages_5.chickenEggs.srfi-143
- chickenPackages_5.chickenEggs.srfi-144
- chickenPackages_5.chickenEggs.srfi-145
- chickenPackages_5.chickenEggs.srfi-146
- chickenPackages_5.chickenEggs.srfi-151
- chickenPackages_5.chickenEggs.srfi-152
- chickenPackages_5.chickenEggs.srfi-158
- chickenPackages_5.chickenEggs.srfi-160
- chickenPackages_5.chickenEggs.srfi-171
- chickenPackages_5.chickenEggs.srfi-173
- chickenPackages_5.chickenEggs.srfi-174
- chickenPackages_5.chickenEggs.srfi-178
- chickenPackages_5.chickenEggs.srfi-179
- chickenPackages_5.chickenEggs.srfi-18
- chickenPackages_5.chickenEggs.srfi-180
- chickenPackages_5.chickenEggs.srfi-189
- chickenPackages_5.chickenEggs.srfi-19
- chickenPackages_5.chickenEggs.srfi-193
- chickenPackages_5.chickenEggs.srfi-194
- chickenPackages_5.chickenEggs.srfi-196
- chickenPackages_5.chickenEggs.srfi-197
- chickenPackages_5.chickenEggs.srfi-203
- chickenPackages_5.chickenEggs.srfi-207
- chickenPackages_5.chickenEggs.srfi-209
- chickenPackages_5.chickenEggs.srfi-214
- chickenPackages_5.chickenEggs.srfi-216
- chickenPackages_5.chickenEggs.srfi-217
- chickenPackages_5.chickenEggs.srfi-227
- chickenPackages_5.chickenEggs.srfi-228
- chickenPackages_5.chickenEggs.srfi-232
- chickenPackages_5.chickenEggs.srfi-25
- chickenPackages_5.chickenEggs.srfi-252
- chickenPackages_5.chickenEggs.srfi-253
- chickenPackages_5.chickenEggs.srfi-259
- chickenPackages_5.chickenEggs.srfi-27
- chickenPackages_5.chickenEggs.srfi-29
- chickenPackages_5.chickenEggs.srfi-34
- chickenPackages_5.chickenEggs.srfi-35
- chickenPackages_5.chickenEggs.srfi-37
- chickenPackages_5.chickenEggs.srfi-38
- chickenPackages_5.chickenEggs.srfi-4-comprehensions
- chickenPackages_5.chickenEggs.srfi-41
- chickenPackages_5.chickenEggs.srfi-42
- chickenPackages_5.chickenEggs.srfi-45
- chickenPackages_5.chickenEggs.srfi-47
- chickenPackages_5.chickenEggs.srfi-48
- chickenPackages_5.chickenEggs.srfi-5
- chickenPackages_5.chickenEggs.srfi-51
- chickenPackages_5.chickenEggs.srfi-60
- chickenPackages_5.chickenEggs.srfi-63
- chickenPackages_5.chickenEggs.srfi-64
- chickenPackages_5.chickenEggs.srfi-66
- chickenPackages_5.chickenEggs.srfi-67
- chickenPackages_5.chickenEggs.srfi-69
- chickenPackages_5.chickenEggs.srfi-71
- chickenPackages_5.chickenEggs.srfi-74
- chickenPackages_5.chickenEggs.srfi-78
- chickenPackages_5.chickenEggs.srfi-94
- chickenPackages_5.chickenEggs.srfi-95
- chickenPackages_5.chickenEggs.srfi-99
- chickenPackages_5.chickenEggs.ssax
- chickenPackages_5.chickenEggs.ssql
- chickenPackages_5.chickenEggs.stack
- chickenPackages_5.chickenEggs.stalin
- chickenPackages_5.chickenEggs.states
- chickenPackages_5.chickenEggs.statistics
- chickenPackages_5.chickenEggs.stb-image
- chickenPackages_5.chickenEggs.stb-image-resize
- chickenPackages_5.chickenEggs.stb-image-write
- chickenPackages_5.chickenEggs.stemmer
- chickenPackages_5.chickenEggs.stfl
- chickenPackages_5.chickenEggs.string-utils
- chickenPackages_5.chickenEggs.strse
- chickenPackages_5.chickenEggs.stty
- chickenPackages_5.chickenEggs.svgpath
- chickenPackages_5.chickenEggs.svnwiki-sxml
- chickenPackages_5.chickenEggs.sxml-modifications
- chickenPackages_5.chickenEggs.sxml-serializer
- chickenPackages_5.chickenEggs.sxml-transforms
- chickenPackages_5.chickenEggs.sxpath
- chickenPackages_5.chickenEggs.symbol-utils
- chickenPackages_5.chickenEggs.synch
- chickenPackages_5.chickenEggs.sysexits
- chickenPackages_5.chickenEggs.system
- chickenPackages_5.chickenEggs.system-information
- chickenPackages_5.chickenEggs.tabular
- chickenPackages_5.chickenEggs.taglib
- chickenPackages_5.chickenEggs.tcp-server
- chickenPackages_5.chickenEggs.tcp6
- chickenPackages_5.chickenEggs.termbox
- chickenPackages_5.chickenEggs.test
- chickenPackages_5.chickenEggs.test-generative
- chickenPackages_5.chickenEggs.test-new-egg
- chickenPackages_5.chickenEggs.test-utils
- chickenPackages_5.chickenEggs.this
- chickenPackages_5.chickenEggs.thread-utils
- chickenPackages_5.chickenEggs.tiger-hash
- chickenPackages_5.chickenEggs.timed-resource
- chickenPackages_5.chickenEggs.tiny-prolog
- chickenPackages_5.chickenEggs.toml
- chickenPackages_5.chickenEggs.topham
- chickenPackages_5.chickenEggs.trace
- chickenPackages_5.chickenEggs.transducers
- chickenPackages_5.chickenEggs.transmission
- chickenPackages_5.chickenEggs.traversal
- chickenPackages_5.chickenEggs.tree
- chickenPackages_5.chickenEggs.tree-walkers
- chickenPackages_5.chickenEggs.trie
- chickenPackages_5.chickenEggs.tweetnacl
- chickenPackages_5.chickenEggs.type-extensions
- chickenPackages_5.chickenEggs.typeclass
- chickenPackages_5.chickenEggs.typed-records
- chickenPackages_5.chickenEggs.udp
- chickenPackages_5.chickenEggs.udp6
- chickenPackages_5.chickenEggs.unitconv
- chickenPackages_5.chickenEggs.unitex-named-chars
- chickenPackages_5.chickenEggs.unsafe
- chickenPackages_5.chickenEggs.uri-common
- chickenPackages_5.chickenEggs.uri-generic
- chickenPackages_5.chickenEggs.uri-match
- chickenPackages_5.chickenEggs.utf8
- chickenPackages_5.chickenEggs.uuid
- chickenPackages_5.chickenEggs.uuid-lib
- chickenPackages_5.chickenEggs.vector-lib
- chickenPackages_5.chickenEggs.vectr
- chickenPackages_5.chickenEggs.vlist
- chickenPackages_5.chickenEggs.web-colors
- chickenPackages_5.chickenEggs.with-current-directory
- chickenPackages_5.chickenEggs.ws-client
- chickenPackages_5.chickenEggs.x11-colors
- chickenPackages_5.chickenEggs.xdg-basedir
- chickenPackages_5.chickenEggs.xj
- chickenPackages_5.chickenEggs.xlib
- chickenPackages_5.chickenEggs.xml-rpc
- chickenPackages_5.chickenEggs.yaml
- chickenPackages_5.chickenEggs.yasos
- chickenPackages_5.chickenEggs.z3
- chickenPackages_5.chickenEggs.zlib
- chickenPackages_5.chickenEggs.zmq
- chickenPackages_5.chickenEggs.zshbrev
- chickenPackages_5.chickenEggs.zstd
- chickenPackages_5.chickenEggs.zxcvbn
- chickenPackages_5.egg2nix

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/433689
base-commit: 1a3a9cc46a8c818478ed41ae3d684c6107f46adc
