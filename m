From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix graphical nixos tests on darwin
Date: Sat, 19 Sep 2026 01:19:55 +0000
Message-ID: <564419.c5738202672@nixpkgs.nixlore.dev>
In-Reply-To: <564419@nixpkgs.nixlore.dev>
References: <564419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564419#issuecomment-5738202672
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar without this PR, the VM doesn't get a GPU, so any x11 test will fail on Darwin, e.g.
```
$ nix build --file . nixosTests.sddm.default -L
[...]
vm-test-run-sddm> machine: waiting for (?i)select your user to appear on screen
vm-test-run-sddm> !!! Traceback (most recent call last):
vm-test-run-sddm> !!!   File "/nix/store/4r9jsyszz2rckhak1b5wgcjmjnbjg0az-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/driver.py", line 395, in test_script
vm-test-run-sddm> !!!     exec(self.tests, symbols, None)
vm-test-run-sddm> !!!     ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
vm-test-run-sddm> !!!   File "<string>", line 2, in <module>
vm-test-run-sddm> !!!   File "/nix/store/4r9jsyszz2rckhak1b5wgcjmjnbjg0az-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py", line 1276, in wait_for_text
vm-test-run-sddm> !!!     retry(screen_matches, as_timedelta(timeout))
vm-test-run-sddm> !!!     ~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
vm-test-run-sddm> !!!   File "/nix/store/4r9jsyszz2rckhak1b5wgcjmjnbjg0az-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py", line 141, in retry
vm-test-run-sddm> !!!     if fn(False):
vm-test-run-sddm> !!!        ~~^^^^^^^
vm-test-run-sddm> !!!   File "/nix/store/4r9jsyszz2rckhak1b5wgcjmjnbjg0az-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py", line 1265, in screen_matches
vm-test-run-sddm> !!!     variants = self.get_screen_text_variants()
vm-test-run-sddm> !!!   File "/nix/store/4r9jsyszz2rckhak1b5wgcjmjnbjg0az-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py", line 1236, in get_screen_text_variants
vm-test-run-sddm> !!!     return perform_ocr_variants_on_screenshot(screenshot_path)
vm-test-run-sddm> !!!   File "/nix/store/4r9jsyszz2rckhak1b5wgcjmjnbjg0az-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/ocr.py", line 48, in perform_ocr_variants_on_screenshot
vm-test-run-sddm> !!!     return [future.result() for future in future_results]
vm-test-run-sddm> !!!             ~~~~~~~~~~~~~^^
vm-test-run-sddm> !!!   File "/nix/store/4l8r0s2r5fna7src82b5fc2hixdvfyw0-python3-3.14.7/lib/python3.14/concurrent/futures/_base.py", line 454, in result
vm-test-run-sddm> !!!     return self.__get_result()
vm-test-run-sddm> !!!            ~~~~~~~~~~~~~~~~~^^
vm-test-run-sddm> !!!   File "/nix/store/4l8r0s2r5fna7src82b5fc2hixdvfyw0-python3-3.14.7/lib/python3.14/concurrent/futures/_base.py", line 396, in __get_result
vm-test-run-sddm> !!!     raise self._exception
vm-test-run-sddm> !!!   File "/nix/store/4l8r0s2r5fna7src82b5fc2hixdvfyw0-python3-3.14.7/lib/python3.14/concurrent/futures/thread.py", line 86, in run
vm-test-run-sddm> !!!     result = ctx.run(self.task)
vm-test-run-sddm> !!!   File "/nix/store/4l8r0s2r5fna7src82b5fc2hixdvfyw0-python3-3.14.7/lib/python3.14/concurrent/futures/thread.py", line 73, in run
vm-test-run-sddm> !!!     return fn(*args, **kwargs)
vm-test-run-sddm> !!!   File "/nix/store/4r9jsyszz2rckhak1b5wgcjmjnbjg0az-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/ocr.py", line 75, in _run_tesseract
vm-test-run-sddm> !!!     raise MachineError(f"OCR failed with exit code {ret.returncode}")
vm-test-run-sddm> !!! test_driver.errors.MachineError: OCR failed with exit code 1
```
