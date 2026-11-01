From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qt6Packages: avoid using kdePackages
Date: Sun, 01 Nov 2026 12:27:06 +0000
Message-ID: <528151.rc4435583968@nixpkgs.nixlore.dev>
In-Reply-To: <528151.rc4435555090@nixpkgs.nixlore.dev>
References: <528151@nixpkgs.nixlore.dev> <528151.rc4435555090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528151#discussion_r4435583968
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/misc/kquickimageeditor/default.nix b/pkgs/kde/misc/kquickimageeditor/default.nix
> @@ -42,6 +38,8 @@ stdenv.mkDerivation rec {
>    ];
>    dontWrapQtApps = true;
>  
> +  # Project doesn't exist in ../../generated/licenses.json so we write it

> This will be generated if you run `maintainers/scripts/kde/collect-licenses.py`.

`collect-licenses.sh` failed for me with:

```
error: build of '/nix/store/04dwwb5j49rys57arjvwli6srzszjkvi-python3.14-reuse-6.2.0.drv' on 'ssh://doronbehar@build-box.nix-community.org' failed: builder for '/nix/store/04dwwb5j49rys57arjvwli6srzszjkvi-python3.14-reuse-6.2.0.drv' failed to produce output path for output 'man' at "/nix/store/04dwwb5j49rys57arjvwli6srzszjkvi-python3.14-reuse-6.2.0.drv.chroot/root/nix/store/zbkqdjjghz8cpbgm1dpzy3j1xwpl4p0d-python3.14-reuse-6.2.0-man"
error: Cannot build '/nix/store/04dwwb5j49rys57arjvwli6srzszjkvi-python3.14-reuse-6.2.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/cx00rd86xgg736d7im0w03rq33mfisgd-python3.14-reuse-6.2.0-dist
         /nix/store/hwb03ypn66bi9dwj4yh1gjgkb9s2sx4s-python3.14-reuse-6.2.0
         /nix/store/k0bpyl86cvg0mp6acsqnx1lp50hmvgh6-python3.14-reuse-6.2.0-doc
         /nix/store/zbkqdjjghz8cpbgm1dpzy3j1xwpl4p0d-python3.14-reuse-6.2.0-man
       Last 25 log lines:
       > tests/test_header.py ................................................... [ 86%]
       > ..                                                                       [ 87%]
       > tests/test_lint.py .s.....................                               [ 89%]
       > tests/test_project.py .................................                  [ 93%]
       > tests/test_report.py ................................................... [ 98%]
       > ........                                                                 [ 99%]
       > tests/test_vcs.py ssss                                                   [100%]
       >
       > =============================== warnings summary ===============================
       > tests/test_cli_lint.py::TestLint::test_dep5
       > tests/test_cli_lint.py::TestLint::test_dep5_decode_error
       > tests/test_cli_lint.py::TestLint::test_dep5_parse_error
       > tests/test_project.py::test_project_conflicting_global_licensing
       > tests/test_project.py::test_reuse_info_of_binary_succeeds
       > tests/test_project.py::test_find_global_licensing_conflict
       > tests/test_project.py::test_duplicate_field_dep5
       > tests/test_report.py::TestGenerateFileReport::test_to_dict_lint_source_information
       >   /nix/store/hwb03ypn66bi9dwj4yh1gjgkb9s2sx4s-python3.14-reuse-6.2.0/lib/python3.14/site-packages/reuse/project.py:332: PendingDeprecationWarning: '.reuse/dep5' is deprecated. You are recommended to instead use REUSE.toml. Use `reuse convert-dep5` to convert.
       >     warnings.warn(
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > ================= 872 passed, 56 skipped, 8 warnings in 8.26s ==================
       > Finished executing pytestCheckPhase
       > Running phase: pytestcachePhase
       > Running phase: pytestRemoveBytecodePhase
       For full logs, run:
         nix log /nix/store/04dwwb5j49rys57arjvwli6srzszjkvi-python3.14-reuse-6.2.0.drv
```
