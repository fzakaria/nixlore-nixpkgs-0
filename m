From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] haskellPackages: clean up overrides for failing / broken packages
Date: Thu, 30 Apr 2026 10:16:06 +0000
Message-ID: <511554.c4351603410@nixpkgs.nixlore.dev>
In-Reply-To: <511554@nixpkgs.nixlore.dev>
References: <511554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511554#issuecomment-4351603410
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511554`
Commit: `d341aa8d6d2f9695e77a6f7ef0687e442d61eab6`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- haskellPackages.beam-duckdb
- haskellPackages.beam-duckdb.doc
- haskellPackages.eventlog-live-otelcol
- haskellPackages.eventlog-live-otelcol.doc

  :white_check_mark: 16 packages built:

- haskell.package-list
- haskell.packages.ghc96.haskell-language-server
- haskell.packages.ghc98.haskell-language-server
- haskellPackages.crypt-sha512
- haskellPackages.crypt-sha512.doc
- haskellPackages.dom-parser
- haskellPackages.dom-parser.doc
- haskellPackages.grapesy
- haskellPackages.grapesy.data
- haskellPackages.grapesy.doc
- haskellPackages.http2-tls
- haskellPackages.http2-tls.doc
- haskellPackages.hw-hedgehog
- haskellPackages.hw-hedgehog.doc
- haskellPackages.hw-string-parse
- haskellPackages.hw-string-parse.doc

---

Error logs: `x86_64-linux`

haskellPackages.beam-duckdb
<pre>

        Use -p &#x27;/Counting records from an Apache Iceberg table/&#x27; to rerun this test only.
      Test parsing date columns from Apache Iceberg table:              FAIL
        Exception: SQLError {sqlErrorMessage = &quot;Catalog Error: Table Function with name \&quot;iceberg_scan\&quot; is not in the catalog, but it exists in the iceberg extension.\n\nPlease try installing and loading the iceberg extension by running:\nINSTALL iceberg;\nLOAD iceberg;\n\nAlternatively, consider enabling auto-install and auto-load by running:\nSET autoinstall_known_extensions=1;\nSET autoload_known_extensions=1;&quot;, sqlErrorType = Nothing, sqlErrorQuery = Just (Query {fromQuery = &quot;SELECT MIN(\&quot;t0\&quot;.\&quot;l_shipdate\&quot;) AS \&quot;res0\&quot; FROM iceberg_scan(&#x27;tests/data/lineitem_iceberg&#x27;, allow_moved_paths=True) AS \&quot;t0\&quot;&quot;})}
        HasCallStack backtrace:
          collectBacktraces, called at libraries/ghc-internal/src/GHC/Internal/Exception.hs:169:13 in ghc-internal:GHC.Internal.Exception
          toExceptionWithBacktrace, called at libraries/ghc-internal/src/GHC/Internal/IO.hs:260:11 in ghc-internal:GHC.Internal.IO
          throwIO, called at ./Control/Concurrent/Async.hs:78:13 in tasty-1.5.4-DTyTo5ofnXd2BtSMzgmefH:Control.Concurrent.Async

        Use -p &#x27;/Test parsing date columns from Apache Iceberg table/&#x27; to rerun this test only.
    CSV
      Counting records from a CSV file:                                 OK (0.02s)
      Query from a CSV file:                                            OK (0.02s)

2 out of 34 tests failed (17.69s)
Test suite beam-duckdb-test: FAIL
Test suite logged to: dist/test/beam-duckdb-0.2.0.0-beam-duckdb-test.log
0 of 1 test suites (0 of 1 test cases) passed.</pre>

haskellPackages.eventlog-live-otelcol
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.8N3LXCjMbx/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.8N3LXCjMbx/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/yfxw7npmn41s5iqr2izg9wn0gjr6ss4p-eventlog-live-otelcol-0.5.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/snrrdifprdfagwpvd5bzniwrfqxlz8p0-eventlog-live-otelcol-0.5.0.0-doc/share/doc/eventlog-live-otelcol-0.5.0.0 --with-gcc=gcc --package-db=/build/tmp.8N3LXCjMbx/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/2iaawa9vbqas51lgpn4cjnnfdv74x8fn-ncurses-6.6/lib --extra-lib-dirs=/nix/store/hyai3q7gvdfppw4ky7s2mvhxvfyp5bh7-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/qph045w6z4ss6l0awl1sh228gdx98xns-elfutils-0.194/lib --extra-lib-dirs=/nix/store/1agm3iac17cykdmabxck60vwk5sjk4wc-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/8xlwd35bpmj7n6bzjwfnr6vidpwicjdd-numactl-2.0.18/lib
Using Parsec parser
Configuring eventlog-live-otelcol-0.5.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    hs-opentelemetry-otlp &gt;=0.1.0 &amp;&amp; &lt;0.2
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-6bbd:Distribution.Simple.Configure
</pre>
