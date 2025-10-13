From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-oneapi.{base,hpc}: init at 2025.2.1.44
Date: Mon, 13 Oct 2025 03:32:21 +0000
Message-ID: <448561.rc2425159341@nixpkgs.nixlore.dev>
In-Reply-To: <448561.patch.6f80e9070507@nixpkgs.nixlore.dev>
References: <448561@nixpkgs.nixlore.dev> <448561.patch.6f80e9070507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448561#discussion_r2425159341
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-oneapi/base.nix b/pkgs/by-name/in/intel-oneapi/base.nix
> @@ -0,0 +1,254 @@
> [...]
> +      # fi_info, fi_pingpong: exits with 1 even if ran with `--help`
> +      # gdb-openapi: Python not initialized
> +      # hydra_bstrap_proxy, hydra_nameserver, hydra_pmi_proxy: doesn't respect --help
> +      # mpirun: can't find mpiexec.hydra for some reason
> +      # sycl-ls, sycl-trace: doesn't respect --help
> +      regex_skip="(.*-32)|(IMB-.*)|fi_info|fi_pingpong|gdb-oneapi|hydra_bstrap_proxy|hydra_nameserver|hydra_pmi_proxy|mpirun|sycl-ls|sycl-trace"
> +      export I_MPI_ROOT="${intel-oneapi.base}/mpi/latest"
> +      for bin in "${intel-oneapi}"/bin/*; do

> [!IMPORTANT]
> This is a blocking review comment.
```suggestion
      for bin in "${intel-oneapi.base}"/bin/*; do
```
Evaluation failed because this isn't a derivation:
```console
$ NIXPKGS_ALLOW_UNFREE=1 nix build --impure -L .#intel-oneapi.base.passthru.tests.all-binaries-run --no-link
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'intel-oneapi-test-all-binaries-run'
         whose name attribute is located at /nix/store/z2h3g860r1zzis5hdpwgsxmkij5faigh-source/pkgs/stdenv/generic/make-derivation.nix:544:13

       … while evaluating attribute 'buildCommand' of derivation 'intel-oneapi-test-all-binaries-run'
         at /nix/store/z2h3g860r1zzis5hdpwgsxmkij5faigh-source/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: cannot coerce a set to a string: { base = { type = "derivation"; __ignoreNulls = true; __structuredAttrs = false; all = «thunk»; args = [ "-e" /nix/store/z2h3g860r1zzis5hdpwgsxmkij5faigh-source/pkgs/stdenv/generic/source-stdenv.sh /nix/store/z2h3g860r1zzis5hdpwgsxmkij5faigh-source/pkgs/stdenv/generic/default-builder.sh ]; autoPatchelfIgnoreMissingDeps = [ "libcuda.so.1" "libffi.so.6" "libgdbm.so.4" "libopencl-clang.so.14" ]; buildInputs = [ { type = «thunk»; CPPFLAGS = "-I/nix/store/b67avdn1yxlzl84nn96w0dadpmhpv5j9-bzip2-1.0.8-dev/include -I/nix/store/b8271yyj4cr43p2ri9v1qg6vavl4qn5p-libffi-3.5.1-dev/include -I/nix/store/drjdazfxbhm4ywgzrrq08nrfpylkpahl-util-linux-minimal-2.41.1-dev/include -I/nix/store/rz4bmcm8dwsy7ylx6rhffkwkqn6n8srn-ncurses-6.5-dev/include -I/nix/store/m75jp378q11y19h9j033k82dr17sgn7w-xz-5.8.1-dev/include -I/nix/store/29mcvdnd9s6sp46cjmqm0pfg4xs56rik-zlib-1.3.1-dev/include -I/nix/store/qqfiw89h8j4pilcyqapldzq5vf0vqgxy-openssl-3.5.1-dev/include -I/nix/store/w3ibvzff0yrpg8abrl8n2fxn0d9fpfpc-sqlite-3.50.2-dev/include -I/nix/store/mmdhpar058chcpmmbsa5sd7fnx1hjlbx-mpdecimal-4.0.1-dev/include -I/nix/store/gcg8vgv846ippc10l2ximay0r6bal97a-expat-2.7.1-dev/include -I/nix/store/nr0jqrcacz28i4cckw8b5cb0ffd1qcn5-bluez-headers-5.83/include -I/nix/store/dibyzz5gsq02aw9kwqb2c94hj0agxd68-tzdata-2025b-dev/include -I/nix/store/hzad07k9wkd0h6dg4gf0hwrim2cn1h1p-gdbm-1.25-dev/include -I/nix/store/xkl7b7vd4d91ra6i49n3myp66kffda8v-readline-8.3p1-dev/include"; LDFLAGS = "-L/nix/store/x1nn5jrx1im7wmmn1xmpjvyf072s5k75-bzip2-1.0.8/lib -L/nix/store/i6a553gjc2i4r4p54qk5mdy3ybsiydwk-libffi-3.5.1/lib -L/nix/store/qcxrf6hi3afinicfhfi73n3c8y3zlyk0-util-linux-minimal-2.41.1-lib/lib -L/nix/store/6zdgga8jx741p46wmx8xyibwz3x3fps6-ncurses-6.5/lib -L/nix/store/mjszfnqrfid0c9b4dnaydkz43cmg23k7-xz-5.8.1/lib -L/nix/store/09sifcahf0j1xnw80k9l33jzcs1p2qbw-zlib-1.3.1/lib -L/nix/store/gi615r79j260ihhzdkhrg6qva9wfrbyy-openssl-3.5.1/lib -L/nix/store/8bsyjdxv61ha88hjrpgl6nyfjxfqnphx-sqlite-3.50.2/lib -L/nix/store/jqxpwk7s4ma2c8nzfcj9n60rryhdfrxd-mpdecimal-4.0.1/lib -L/nix/store/wdbr9yrvz0vgsii826wlidr48m7rafdf-expat-2.7.1/lib -L/nix/store/nr0jqrcacz28i4cckw8b5cb0ffd1qcn5-bluez-headers-5.83/lib -L/nix/store/795l5yj7fa6wqdkknhgja1n46y441qyp-tzdata-2025b/lib -L/nix/store/7vsm0dg9hl6cx0jz7q4xi8qkqqbdc52s-gdbm-1.25-lib/lib -L/nix/store/qiir04g2blvd7nzw501v8h44w4qjyzj2-readline-8.3p1/lib"; LIBS = ""; «91 attributes elided» } { «46 attributes elided» } { «62 attributes elided» } «77 items elided» ]; «46 attributes elided» }; «5 attributes elided» }
```
