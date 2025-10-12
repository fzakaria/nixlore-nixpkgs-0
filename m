From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama: attempts illegal instruction execution
Date: Sun, 12 Oct 2025 00:13:00 +0000
Message-ID: <450941.c3393757296@nixpkgs.nixlore.dev>
In-Reply-To: <450941@nixpkgs.nixlore.dev>
References: <450941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450941#issuecomment-3393757296
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well it's decided it's also going to fail to build now too after setting `nixpkgs.config.rocmSupport = true`
```
[1/18/42 built, 9/223/241 copied (6358.7/13746.4 MiB), 1527.7/4021.9 MiB DL] building geoclue-2.7.2 (fixupPhase): shrinking /nix/store/hcgvl09j31w3kq01cy3ha047490k8i0f-geoclue-2.7.2/libexec/geoclue-2.0/demos/.where-am-i-wrapperror: Cannot build '/nix/store/38hs3zap4kbqc101n1wdijmxm7gyfp3j-python3.13-safetensors-0.6.2.drv'.
       Reason: builder failed with exit code 132.
       Output paths:
         /nix/store/4mj7kpbbh25gg9a44nd3dhy5xca8wvf2-python3.13-safetensors-0.6.2
         /nix/store/vcrjc9qy6kqhs1mfhnywarqq1xwmzhkx-python3.13-safetensors-0.6.2-dist
       Last 25 log lines:
       >   File "/nix/store/4acjyrp5y03mx90598j8hnz2z58f9bas-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
       >   File "/nix/store/4acjyrp5y03mx90598j8hnz2z58f9bas-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
       >   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/runner.py", line 567 in collect_one_node
       >   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 839 in _collect_one_node
       >   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 974 in genitems
       >   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 979 in genitems
       >   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 813 in perform_collect
       >   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 353 in pytest_collection
       >   File "/nix/store/4acjyrp5y03mx90598j8hnz2z58f9bas-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
       >   File "/nix/store/4acjyrp5y03mx90598j8hnz2z58f9bas-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
       >   File "/nix/store/4acjyrp5y03mx90598j8hnz2z58f9bas-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
       >   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 342 in _main
       >   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 289 in wrap_session
       >   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py", line 336 in pytest_cmdline_main
       >   File "/nix/store/4acjyrp5y03mx90598j8hnz2z58f9bas-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
       >   File "/nix/store/4acjyrp5y03mx90598j8hnz2z58f9bas-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
       >   File "/nix/store/4acjyrp5y03mx90598j8hnz2z58f9bas-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
       >   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/config/__init__.py", line 175 in main
       >   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/config/__init__.py", line 201 in console_main
       >   File "/nix/store/djaak05b70dhwhcck6sd35qzy7iykn34-python3.13-pytest-8.4.1/lib/python3.13/site-packages/pytest/__main__.py", line 9 in <module>
       >   File "<frozen runpy>", line 88 in _run_code
       >   File "<frozen runpy>", line 198 in _run_module_as_main
       >
       > Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg (total: 2)
       > /nix/store/zycbp85r8hvm2mpdaginn4076bxik62x-pytest-check-hook/nix-support/setup-hook: line 23:   965 Illegal instruction        (core dumped) /nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13 "${flagsArray[@]}"
       For full logs, run:
         nix log /nix/store/38hs3zap4kbqc101n1wdijmxm7gyfp3j-python3.13-safetensors-0.6.2.drv
error: Cannot build '/nix/store/c4b7z3if7g6vf85ilzpzixdiizdz3zc3-python3.13-accelerate-1.10.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ibpb7q6n9dc8mgg505k6fkfycav825zp-python3.13-accelerate-1.10.1-dist
         /nix/store/q6bhj1id12cz50ja1m75750pybxbp8wr-python3.13-accelerate-1.10.1
error: Cannot build '/nix/store/1s2rgysgrj44vdh14g97n4a1l1778lxn-python3.13-transformers-4.56.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/q2pkn9433yy0bss88kr141fvwyd13q6p-python3.13-transformers-4.56.2-dist
         /nix/store/ra3ylcjkpa7x24awrvcaflm7i5m6vy06-python3.13-transformers-4.56.2
error: Cannot build '/nix/store/m16hwcyyaxyhmh4cv1j491agyr7b78r2-open-webui-0.6.32.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3ck3awzz74rv7pmsm180s73zlgjssijm-open-webui-0.6.32
         /nix/store/qf8xmixmhv29skfq30fy18k5a1wk7i8n-open-webui-0.6.32-dist
error: Cannot build '/nix/store/fmsccj468qfk24wf705v9iw33fi8yf7c-unit-open-webui.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0vzrw1n976jq15m3fhdjbk0phbg0qiqm-unit-open-webui.service
error: Cannot build '/nix/store/hjrab1diivdv1fa7k7sx5md8pmip0cl7-system-units.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/317qpkqzws1zayhi2b9ajg0857ggwpn5-system-units
error: Cannot build '/nix/store/nhijxq5li9abi790yx1h70g68ih5xw4f-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/asyrpyccdk5x3inmy14s4v2vkaz8ibn1-etc
error: Cannot build '/nix/store/knnf0m4y78ls18n1icm1xdyfxl3y96fx-nixos-system-cantaloupe-25.11.20251002.7df7ff7.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/020mhmjbb3gq4kynj3ar40czjcmr1glx-nixos-system-cantaloupe-25.11.20251002.7df7ff7
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."cantaloupe".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```
