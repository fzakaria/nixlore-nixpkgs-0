From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix graphical nixos tests on darwin
Date: Tue, 22 Sep 2026 22:26:21 +0000
Message-ID: <564419.rc4077164046@nixpkgs.nixlore.dev>
In-Reply-To: <564419.rc4070254110@nixpkgs.nixlore.dev>
References: <564419@nixpkgs.nixlore.dev> <564419.rc4070254110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564419#discussion_r4077164046
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
> @@ -258,7 +258,7 @@ in
>          # If needed, this can still be turned off.
>          virtualisation.qemu.enableSharedMemory = lib.mkDefault isLinux;
>          # Needed for screenshots to work (in e.g `nixosTests.login`)
> -        virtualisation.qemu.options = lib.optionals (isLinux && isAarch64) [
> +        virtualisation.qemu.options = lib.optionals pkgs.stdenv.hostPlatform.isAarch64 [

Is your `aarch64-linux` machine GPU enabled and requires the GPU to operate?

---

I don't see a test in the tree that would force `aarch64-linux` for the target VM that we could run as-is on a `x86_64-linux`. But we can construct it like this:

With the fix this passes:
```shell
$ nix build --impure --builders-use-substitutes --no-link -L --expr '
    let
      pkgs = import ./. { system = "x86_64-linux"; };
    in
    pkgs.nixosTests.sddm.default.extend {
      modules = [
        ({ lib, ... }: {
          node.pkgsReadOnly = false;

          nodes.machine = {
            nixpkgs.buildPlatform = "aarch64-linux";
            nixpkgs.hostPlatform = "aarch64-linux";
          };

          testScript = lib.mkForce "start_all()\nmachine.wait_for_text(\"(?i)select your user\")\nmachine.screenshot(\"sddm-aarch64\")\n";
        })
      ];
    }
  '
```
But without the fix:
```shell
vm-test-run-sddm> machine # qemu-system-aarch64: invalid accelerator kvm
vm-test-run-sddm> machine # qemu-system-aarch64: falling back to tcg
vm-test-run-sddm> !!! Traceback (most recent call last):
vm-test-run-sddm> !!!   File "/nix/store/v2jww8gww82h1whrb7s33ahcjmvzc5bl-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/driver.py", line 395, in test_script
vm-test-run-sddm> !!!     exec(self.tests, symbols, None)
vm-test-run-sddm> !!!     ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
vm-test-run-sddm> !!!   File "<string>", line 2, in <module>
vm-test-run-sddm> !!!   File "/nix/store/v2jww8gww82h1whrb7s33ahcjmvzc5bl-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py", line 1276, in wait_for_text
vm-test-run-sddm> !!!     retry(screen_matches, as_timedelta(timeout))
vm-test-run-sddm> !!!     ~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
vm-test-run-sddm> !!!   File "/nix/store/v2jww8gww82h1whrb7s33ahcjmvzc5bl-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py", line 141, in retry
vm-test-run-sddm> !!!     if fn(False):
vm-test-run-sddm> !!!        ~~^^^^^^^
vm-test-run-sddm> !!!   File "/nix/store/v2jww8gww82h1whrb7s33ahcjmvzc5bl-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py", line 1265, in screen_matches
vm-test-run-sddm> !!!     variants = self.get_screen_text_variants()
vm-test-run-sddm> !!!   File "/nix/store/v2jww8gww82h1whrb7s33ahcjmvzc5bl-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py", line 1236, in get_screen_text_variants
vm-test-run-sddm> !!!     return perform_ocr_variants_on_screenshot(screenshot_path)
vm-test-run-sddm> !!!   File "/nix/store/v2jww8gww82h1whrb7s33ahcjmvzc5bl-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/ocr.py", line 48, in perform_ocr_variants_on_screenshot
vm-test-run-sddm> !!!     return [future.result() for future in future_results]
vm-test-run-sddm> !!!             ~~~~~~~~~~~~~^^
vm-test-run-sddm> !!!   File "/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/lib/python3.14/concurrent/futures/_base.py", line 454, in result
vm-test-run-sddm> !!!     return self.__get_result()
vm-test-run-sddm> !!!            ~~~~~~~~~~~~~~~~~^^
vm-test-run-sddm> !!!   File "/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/lib/python3.14/concurrent/futures/_base.py", line 396, in __get_result
vm-test-run-sddm> !!!     raise self._exception
vm-test-run-sddm> !!!   File "/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/lib/python3.14/concurrent/futures/thread.py", line 86, in run
vm-test-run-sddm> !!!     result = ctx.run(self.task)
vm-test-run-sddm> !!!   File "/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/lib/python3.14/concurrent/futures/thread.py", line 73, in run
vm-test-run-sddm> !!!     return fn(*args, **kwargs)
vm-test-run-sddm> !!!   File "/nix/store/v2jww8gww82h1whrb7s33ahcjmvzc5bl-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/ocr.py", line 75, in _run_tesseract
vm-test-run-sddm> !!!     raise MachineError(f"OCR failed with exit code {ret.returncode}")
vm-test-run-sddm> !!! test_driver.errors.MachineError: OCR failed with exit code 1
vm-test-run-sddm> cleanup
vm-test-run-sddm> kill QemuMachine (pid 46)
vm-test-run-sddm> machine # qemu-system-aarch64: terminating on signal 15 from pid 39 (/nix/store/d64q19q1xjdwfhqx6czvrjgrhq0n3lcc-python3-3.14.7/bin/python3.14)
vm-test-run-sddm> machine # [2026-09-22T22:25:59Z INFO  virtiofsd] Client disconnected, shutting down
vm-test-run-sddm> machine # [2026-09-22T22:25:59Z INFO  virtiofsd] Client disconnected, shutting down
vm-test-run-sddm> machine # [2026-09-22T22:25:59Z INFO  virtiofsd] Client disconnected, shutting down
vm-test-run-sddm> (finished: cleanup, in 0.02 seconds)
```
