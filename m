From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] erlang-ls: remove due to upstream archival
Date: Fri, 03 Oct 2025 02:04:42 +0000
Message-ID: <448119.patch.92747f0ed721@nixpkgs.nixlore.dev>
In-Reply-To: <448119@nixpkgs.nixlore.dev>
References: <448119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448119/commits/92747f0ed721c44e5d7b9c6e9de7daaa82e7612a
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/default.nix     |   1 -
 .../beam-modules/erlang-ls/1576.diff          |  12 -
 .../beam-modules/erlang-ls/default.nix        | 102 --------
 .../beam-modules/erlang-ls/rebar-deps.nix     | 242 ------------------
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   1 -
 6 files changed, 1 insertion(+), 358 deletions(-)
 delete mode 100644 pkgs/development/beam-modules/erlang-ls/1576.diff
 delete mode 100644 pkgs/development/beam-modules/erlang-ls/default.nix
 delete mode 100644 pkgs/development/beam-modules/erlang-ls/rebar-deps.nix

diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
index c27feb625885..2c6dd9cc15dc 100644
--- a/pkgs/development/beam-modules/default.nix
+++ b/pkgs/development/beam-modules/default.nix
@@ -45,7 +45,6 @@ let
       fetchMixDeps = callPackage ./fetch-mix-deps.nix { };
       mixRelease = callPackage ./mix-release.nix { };
 
-      erlang-ls = callPackage ./erlang-ls { };
       erlfmt = callPackage ./erlfmt { };
       elvis-erlang = callPackage ./elvis-erlang { };
 
diff --git a/pkgs/development/beam-modules/erlang-ls/1576.diff b/pkgs/development/beam-modules/erlang-ls/1576.diff
deleted file mode 100644
index 175ff980b09e..000000000000
--- a/pkgs/development/beam-modules/erlang-ls/1576.diff
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/apps/els_lsp/test/els_completion_SUITE.erl b/apps/els_lsp/test/els_completion_SUITE.erl
-index b610b1d4..9c8614f0 100644
---- a/apps/els_lsp/test/els_completion_SUITE.erl
-+++ b/apps/els_lsp/test/els_completion_SUITE.erl
-@@ -711,6 +711,7 @@ exported_types(Config) ->
-             <<"filename_all">>,
-             <<"io_device">>
-         ] ++
-+            [<<"io_server">> || OtpRelease >= 27] ++
-             [<<"location">> || OtpRelease >= 26] ++
-             [
-                 <<"mode">>,
diff --git a/pkgs/development/beam-modules/erlang-ls/default.nix b/pkgs/development/beam-modules/erlang-ls/default.nix
deleted file mode 100644
index 8372aaccbafb..000000000000
--- a/pkgs/development/beam-modules/erlang-ls/default.nix
+++ /dev/null
@@ -1,102 +0,0 @@
-{
-  erlang,
-  fetchFromGitHub,
-  fetchgit,
-  fetchHex,
-  rebar3Relx,
-  buildRebar3,
-  rebar3-proper,
-  stdenv,
-  writeScript,
-  lib,
-}:
-let
-  version = "1.1.0";
-  owner = "erlang-ls";
-  repo = "erlang_ls";
-
-  deps = import ./rebar-deps.nix {
-    inherit fetchHex fetchFromGitHub fetchgit;
-    builder = buildRebar3;
-    overrides = (
-      self: super: {
-        proper = super.proper.overrideAttrs (_: {
-          configurePhase = "true";
-        });
-        redbug = super.redbug.overrideAttrs (_: {
-          patchPhase = ''
-            substituteInPlace rebar.config --replace ", warnings_as_errors" ""
-          '';
-        });
-        json_polyfill = super.json_polyfill.overrideAttrs (_: {
-          # When compiling with erlang >= 27, the json_polyfill rebar script will
-          # delete the json.beam file as it's not needed. However, we need to
-          # adjust this path as the nix build will put the beam file under `ebin`
-          # instead of `$REBAR_DEPS_DIR/json_polyfill/ebin`.
-          postPatch = ''
-            substituteInPlace rebar.config.script --replace "{erlc_compile, \"rm \\\"\$REBAR_DEPS_DIR/json_polyfill/ebin/json.beam\\\"\"}" "{erlc_compile, \"rm \\\"ebin/json.beam\\\"\"}"
-          '';
-        });
-      }
-    );
-  };
-in
-rebar3Relx {
-  pname = "erlang-ls";
-
-  inherit version;
-
-  src = fetchFromGitHub {
-    inherit owner repo;
-    hash = "sha256-MSDBU+blsAdeixaHMMXmeMJ+9Yrzn3HekE8KbIc/Guo=";
-    rev = version;
-  };
-
-  # remove when fixed upstream https://github.com/erlang-ls/erlang_ls/pull/1576
-  patches = lib.optionals (lib.versionAtLeast erlang.version "27") [ ./1576.diff ];
-
-  releaseType = "escript";
-  beamDeps = builtins.attrValues deps;
-
-  buildPlugins = [ rebar3-proper ];
-  buildPhase = "HOME=. make";
-  # based on https://github.com/erlang-ls/erlang_ls/blob/main/.github/workflows/build.yml
-  # these tests are excessively long and we should probably skip them
-  checkPhase = ''
-    HOME=. epmd -daemon
-    HOME=. rebar3 ct
-    HOME=. rebar3 proper --constraint_tries 100
-  '';
-  installFlags = [ "PREFIX=$(out)" ];
-
-  # tests seem to be a bit flaky on darwin, skip them for now
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  passthru.updateScript = writeScript "update.sh" ''
-    #!/usr/bin/env nix-shell
-    #! nix-shell -i bash -p common-updater-scripts coreutils git gnused gnutar gzip "rebar3WithPlugins { globalPlugins = [ beamPackages.rebar3-nix ]; }"
-
-    set -ox errexit
-    latest=$(list-git-tags | sed -n '/[\d\.]\+/p' | sort -V | tail -1)
-    if [[ "$latest" != "${version}" ]]; then
-      nixpkgs="$(git rev-parse --show-toplevel)"
-      nix_path="$nixpkgs/pkgs/development/beam-modules/erlang-ls"
-      update-source-version erlang-ls "$latest" --version-key=version --print-changes --file="$nix_path/default.nix"
-      tmpdir=$(mktemp -d)
-      cp -R $(nix-build $nixpkgs --no-out-link -A erlang-ls.src)/* "$tmpdir"
-      DEBUG=1
-      (cd "$tmpdir" && HOME=. rebar3 as test nix lock -o "$nix_path/rebar-deps.nix")
-      nixfmt "$nix_path/rebar-deps.nix"
-    else
-      echo "erlang-ls is already up-to-date"
-    fi
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/erlang-ls/erlang_ls";
-    description = "Erlang Language Server";
-    platforms = platforms.unix;
-    license = licenses.asl20;
-    mainProgram = "erlang_ls";
-  };
-}
diff --git a/pkgs/development/beam-modules/erlang-ls/rebar-deps.nix b/pkgs/development/beam-modules/erlang-ls/rebar-deps.nix
deleted file mode 100644
index b468a39edcd7..000000000000
--- a/pkgs/development/beam-modules/erlang-ls/rebar-deps.nix
+++ /dev/null
@@ -1,242 +0,0 @@
-# Generated by rebar3_nix
-let
-  fetchOnly = { src, ... }: src;
-in
-{
-  builder ? fetchOnly,
-  fetchHex,
-  fetchgit,
-  fetchFromGitHub,
-  overrides ? (x: y: { }),
-}:
-let
-  self = packages // (overrides self packages);
-  packages = with self; {
-    getopt = builder {
-      name = "getopt";
-      version = "1.0.1";
-      src = fetchHex {
-        pkg = "getopt";
-        version = "1.0.1";
-        sha256 = "sha256-U+Grg7nOtlyWctPno1uAkum9ybPugHIUcaFhwQxZlZw=";
-      };
-      beamDeps = [ ];
-    };
-    zipper = builder {
-      name = "zipper";
-      version = "1.0.1";
-      src = fetchHex {
-        pkg = "zipper";
-        version = "1.0.1";
-        sha256 = "sha256-ah/T4fDMHR31ZCyaDOIXgDZBGwpclkKFHR2idr1zfC0=";
-      };
-      beamDeps = [ ];
-    };
-    quickrand = builder {
-      name = "quickrand";
-      version = "2.0.7";
-      src = fetchHex {
-        pkg = "quickrand";
-        version = "2.0.7";
-        sha256 = "sha256-uKy/iaIkvCF8MHDKi+vG6yNtvn+XZ5k7J0CE6gRNNfA=";
-      };
-      beamDeps = [ ];
-    };
-    providers = builder {
-      name = "providers";
-      version = "1.8.1";
-      src = fetchHex {
-        pkg = "providers";
-        version = "1.8.1";
-        sha256 = "sha256-5FdFrenEdqmkaeoIQOQYqxk2DcRPAaIzME4RikRIa6A=";
-      };
-      beamDeps = [ getopt ];
-    };
-    katana_code = builder {
-      name = "katana_code";
-      version = "2.1.1";
-      src = fetchHex {
-        pkg = "katana_code";
-        version = "2.1.1";
-        sha256 = "sha256-BoDzNSW5qILm9NMCJRixXEb2SL17Db6GkAmA/hwpFAQ=";
-      };
-      beamDeps = [ ];
-    };
-    bucs = builder {
-      name = "bucs";
-      version = "1.0.16";
-      src = fetchHex {
-        pkg = "bucs";
-        version = "1.0.16";
-        sha256 = "sha256-/2pccqUArXrsHuO6FkrjxFDq3uiYsNFR4frKGKyNDWI=";
-      };
-      beamDeps = [ ];
-    };
-    yamerl = builder {
-      name = "yamerl";
-      version = "git";
-      src = fetchFromGitHub {
-        owner = "erlang-ls";
-        repo = "yamerl";
-        rev = "9a9f7a2e84554992f2e8e08a8060bfe97776a5b7";
-        sha256 = "1gb44v27paxwxm443m5f554wiziqi2kd300hgjjdg6fyvy3mvhss";
-      };
-      beamDeps = [ ];
-    };
-    uuid = builder {
-      name = "uuid";
-      version = "2.0.1";
-      src = fetchHex {
-        pkg = "uuid_erl";
-        version = "2.0.1";
-        sha256 = "sha256-q1fKzNUfFwAR5fREzoZfhLQWBeSDqe/MRowa+uyHVTs=";
-      };
-      beamDeps = [ quickrand ];
-    };
-    tdiff = builder {
-      name = "tdiff";
-      version = "0.1.2";
-      src = fetchHex {
-        pkg = "tdiff";
-        version = "0.1.2";
-        sha256 = "sha256-4MLhaPmSUqWIl2jVyPHmUQoYRZLUz6BrIneKGNM9eHU=";
-      };
-      beamDeps = [ ];
-    };
-    redbug = builder {
-      name = "redbug";
-      version = "2.0.6";
-      src = fetchHex {
-        pkg = "redbug";
-        version = "2.0.6";
-        sha256 = "sha256-qtlJhnH0q5HqylCZ/oWmFhgVimNuYoaJLE989K8XHQQ=";
-      };
-      beamDeps = [ ];
-    };
-    rebar3_format = builder {
-      name = "rebar3_format";
-      version = "0.8.2";
-      src = fetchHex {
-        pkg = "rebar3_format";
-        version = "0.8.2";
-        sha256 = "sha256-yo/ydjjCFpWT0USdrL6IlWNBk+0zNOkGtU/JfwgfUhM=";
-      };
-      beamDeps = [ katana_code ];
-    };
-    json_polyfill = builder {
-      name = "json_polyfill";
-      version = "0.1.4";
-      src = fetchHex {
-        pkg = "json_polyfill";
-        version = "0.1.4";
-        sha256 = "sha256-SMOX7iVH+kWe3gGjDsDoVxer7TAQhnpj7qrF8gMnQwM=";
-      };
-      beamDeps = [ ];
-    };
-    jsx = builder {
-      name = "jsx";
-      version = "2.10.0";
-      src = fetchHex {
-        pkg = "jsx";
-        version = "2.10.0";
-        sha256 = "sha256-moPjcEgHKYAWlo21Bvn60PAn3jdUbrg4s64QZMOgrWI=";
-      };
-      beamDeps = [ ];
-    };
-    gradualizer = builder {
-      name = "gradualizer";
-      version = "git";
-      src = fetchFromGitHub {
-        owner = "josefs";
-        repo = "gradualizer";
-        rev = "3021d29d82741399d131e3be38d2a8db79d146d4";
-        sha256 = "052f8x9x93yy00pbkl1745ffnwj3blcm39j12i4k166y1zbnwy00";
-      };
-      beamDeps = [ ];
-    };
-    erlfmt = builder {
-      name = "erlfmt";
-      version = "1.5.0";
-      src = fetchHex {
-        pkg = "erlfmt";
-        version = "1.5.0";
-        sha256 = "sha256-OTOkDPvnkK2U5bZQs2iB3nBFYxkmPBR5tVbpr9vYDHU=";
-      };
-      beamDeps = [ ];
-    };
-    ephemeral = builder {
-      name = "ephemeral";
-      version = "2.0.4";
-      src = fetchHex {
-        pkg = "ephemeral";
-        version = "2.0.4";
-        sha256 = "sha256-Syk9gPdfnEV1/0ucjoiaVoAvQLAYv1fnTxlkTv7myFA=";
-      };
-      beamDeps = [ bucs ];
-    };
-    elvis_core = builder {
-      name = "elvis_core";
-      version = "3.2.5";
-      src = fetchHex {
-        pkg = "elvis_core";
-        version = "3.2.5";
-        sha256 = "sha256-NNkhjwuAclEZA79sy/WesXZd7Pxz/MaDO6XIlZ2384M=";
-      };
-      beamDeps = [
-        katana_code
-        zipper
-      ];
-    };
-    docsh = builder {
-      name = "docsh";
-      version = "0.7.2";
-      src = fetchHex {
-        pkg = "docsh";
-        version = "0.7.2";
-        sha256 = "sha256-Tn20YbsHVA0rw9NmuFE/AZdxLQSVu4V0TzZ9OBUHYTQ=";
-      };
-      beamDeps = [ providers ];
-    };
-    proper_contrib = builder {
-      name = "proper_contrib";
-      version = "0.2.0";
-      src = fetchHex {
-        pkg = "proper_contrib";
-        version = "0.2.0";
-        sha256 = "sha256-jFRRL1zr9JKaG1eqMDfcKk2xe93uOrXUenB14icVCBU=";
-      };
-      beamDeps = [ proper ];
-    };
-    proper = builder {
-      name = "proper";
-      version = "1.3.0";
-      src = fetchHex {
-        pkg = "proper";
-        version = "1.3.0";
-        sha256 = "sha256-SqGS/M3dA/2+UP72IL6dTS+SY1tU9V+4OuwYWZRAPLw=";
-      };
-      beamDeps = [ ];
-    };
-    meck = builder {
-      name = "meck";
-      version = "0.9.0";
-      src = fetchHex {
-        pkg = "meck";
-        version = "0.9.0";
-        sha256 = "sha256-+BPpDdC4myUWoCAaNV6EsavHi1dRqgy/ZpqdhagQrGM=";
-      };
-      beamDeps = [ ];
-    };
-    coveralls = builder {
-      name = "coveralls";
-      version = "2.2.0";
-      src = fetchHex {
-        pkg = "coveralls";
-        version = "2.2.0";
-        sha256 = "sha256-zVTbCqjGS1OSgBicVhns7hOkaiiw8ct3RUTdzBZiBKM=";
-      };
-      beamDeps = [ jsx ];
-    };
-  };
-in
-self
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1ad33906f1d2..4631b0a9a0e8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -864,6 +864,7 @@ mapAliases {
   erlangR26_javac = throw "erlangR26_javac has been removed in favor of erlang_26_javac"; # added 2024-05-24
   erlangR26_odbc_javac = throw "erlangR26_odbc_javac has been removed in favor of erlang_26_odbc_javac"; # added 2024-05-24
 
+  erlang-ls = throw "'erlang-ls' has been removed as it has been archived upstream. Consider using 'erlang-language-platform' instead"; # Added 2025-10-02
   erlang_language_platform = throw "erlang_language_platform has been renamed erlang-language-platform"; # added 2025-04-04
   est-sfs = throw "'est-sfs' has been removed as it was unmaintained in Nixpkgs"; # Added 2025-05-18
   ethabi = throw "ethabi has been removed due to lack of maintainence upstream and no updates in Nixpkgs"; # Added 2024-07-16
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8f7965364e78..dd13369824c7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5865,7 +5865,6 @@ with pkgs;
     ;
 
   inherit (beam.packages.erlang)
-    erlang-ls
     ex_doc
     erlfmt
     elvis-erlang
