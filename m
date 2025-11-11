From: "lonerOrz" <lonerOrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fish: 4.1.2 -> 4.2.0
Date: Tue, 11 Nov 2025 09:23:25 +0000
Message-ID: <460330.c3515799165@nixpkgs.nixlore.dev>
In-Reply-To: <460330@nixpkgs.nixlore.dev>
References: <460330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460330#issuecomment-3515799165
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The tests are failing. If you run `nix-build -A fish.tests` you will likely see:
>
> ```
> vm-test-run-fish-x86_64-linux> machine: output:
> vm-test-run-fish-x86_64-linux> !!! Traceback (most recent call last):
> vm-test-run-fish-x86_64-linux> !!!   File "<string>", line 4, in <module>
> vm-test-run-fish-x86_64-linux> !!!     machine.succeed(
> vm-test-run-fish-x86_64-linux> !!!
> vm-test-run-fish-x86_64-linux> !!! RequestedAssertionFailed: command `fish -ic 'echo $fish_complete_path' | grep -q '/share/fish/completions /etc/fish/generated_completions /root/.cache/fish/generated_completions$'` failed (exit code 1)
> vm-test-run-fish-x86_64-linux> cleanup
> vm-test-run-fish-x86_64-linux> kill machine (pid 9)
> vm-test-run-fish-x86_64-linux> qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/bin/python3.13)
> vm-test-run-fish-x86_64-linux> kill vlan (pid 7)
> vm-test-run-fish-x86_64-linux> (finished: cleanup, in 0.00 seconds)
> ```
Perhaps we need to modify the test code; should `/share/fish/completions` be replaced with `/share/fish/vendor_completions.d`?
https://github.com/fish-shell/fish-shell/commit/c409e816dff448013fd545414818e8de7ca14997
