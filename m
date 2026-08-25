From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Change networking.firewall.checkReversePath to "loose"
Date: Tue, 25 Aug 2026 06:43:31 +0000
Message-ID: <550306.c5406565665@nixpkgs.nixlore.dev>
In-Reply-To: <550306@nixpkgs.nixlore.dev>
References: <550306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550306#issuecomment-5406565665
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems to break `nix-build -A nixosTests.firewall-nftables`.

To be honest I think this is a false-positive. I get the same error output on staging-nixos. To reproduce:
```sh
git clone --depth=1 --branch staging-nixos --single-branch git@github.com:NixOS/nixpkgs.git
nix-build -A nixosTests.firewall-nftables --check
```
Error Output
```sh
walled # [   16.383213] nixos[885]: finished switching to system configuration /nix/store/f7gjnnb9zadl0y0z660l42vnmq79hqgn-nixos-system-walled-test
walled: output:
!!! Traceback (most recent call last):
!!!   File "<string>", line 32, in <module>
!!!     walled.succeed(
!!!
!!! RequestedAssertionFailed: command `/run/booted-system/specialisation/different-config/bin/switch-to-configuration test 2>&1 | grep -qF nftables.service` failed (exit code 1)
cleanup
kill QemuMachine (pid 47)
attacker # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14)
kill QemuMachine (pid 48)
walled # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14)
(finished: cleanup, in 0.11 seconds)
error: Cannot build '/nix/store/2z485fv5wfvmc5iz0h40mbzhbw2r2yq5-vm-test-run-firewall-nftables.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/8dix4rj6431j71y5xgaxd35j3wyvfci1-vm-test-run-firewall-nftables
       Last 25 log lines:
       > walled # [   15.861676] systemd[1]: TPM PCR Measurements skipped, unmet condition check ConditionSecurity=measured-os
       > walled # [   15.862415] systemd[1]: Make TPM PCR Policy skipped, unmet condition check ConditionSecurity=measured-uki
       > walled # [   15.867587] systemd[1]: Reached target Remote File Systems.
       > walled # [   15.868116] systemd[1]: Load Kernel Module efi_pstore skipped, unmet condition check ConditionKernelModuleLoaded=!efi_pstore
       > walled # [   15.871757] systemd[1]: Starting Create SUID/SGID Wrappers...
       > walled # [   15.873282] systemd[1]: Update Boot Loader Random Seed skipped, no trigger condition checks were met.
       > walled # [   15.874049] systemd[1]: Clear Stale Hibernate Storage Info skipped, unmet condition check ConditionPathExists=/sys/firmware/efi/efivars/HibernateLocation-8cf2644b-4b0b-428f-9387-6d876050dc67
       > walled # [   15.875200] systemd[1]: Platform Persistent Storage Archival skipped, unmet condition check ConditionDirectoryNotEmpty=/sys/fs/pstore
       > walled # [   15.876046] systemd[1]: Early TPM SRK Setup skipped, unmet condition check ConditionSecurity=measured-os
       > walled # [   15.876752] systemd[1]: TPM SRK Setup skipped, unmet condition check ConditionSecurity=measured-os
       > walled # [   16.128082] systemd[1]: suid-sgid-wrappers.service: Deactivated successfully.
       > walled # [   16.129319] systemd[1]: Finished Create SUID/SGID Wrappers.
       > walled # [   16.383213] nixos[885]: finished switching to system configuration /nix/store/f7gjnnb9zadl0y0z660l42vnmq79hqgn-nixos-system-walled-test
       > walled: output:
       > !!! Traceback (most recent call last):
       > !!!   File "<string>", line 32, in <module>
       > !!!     walled.succeed(
       > !!!
       > !!! RequestedAssertionFailed: command `/run/booted-system/specialisation/different-config/bin/switch-to-configuration test 2>&1 | grep -qF nftables.service` failed (exit code 1)
       > cleanup
       > kill QemuMachine (pid 47)
       > attacker # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14)
       > kill QemuMachine (pid 48)
       > walled # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14)
       > (finished: cleanup, in 0.11 seconds)
       For full logs, run:
         nix log /nix/store/2z485fv5wfvmc5iz0h40mbzhbw2r2yq5-vm-test-run-firewall-nftables.drv
```
I don't think my PR is related to this failure. That said, if we capture the output of the test, the test exits cleanly (on both branches, this PR and staging-nixos):
```sh
nix-build -A nixosTests.firewall-nftables --check > /dev/null
```
Success Output
```sh
walled # [   15.583375] nixos[936]: finished switching to system configuration /nix/store/f7gjnnb9zadl0y0z660l42vnmq79hqgn-nixos-system-walled-test
walled: (finished: must succeed: /run/booted-system/specialisation/different-config/bin/switch-to-configuration test 2>&1 | grep -qF nftables.service, in 1.82 seconds)
(finished: run the VM test script, in 16.27 seconds)
test script finished in 16.38s
cleanup
kill QemuMachine (pid 47)
attacker # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14)
kill QemuMachine (pid 48)
walled # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14)
(finished: cleanup, in 0.12 seconds)
```
To be honest I don't understand the Mechanics behind this completely but I chatted with an AI about it a little bit I'll attach the relevant output, maybe it's useful to you.

AI Summary of the Problem
> The root cause is a race condition in the test's shell pipeline. The test executes:
> ```sh
> switch-to-configuration test 2>&1 | grep -qF nftables.service
> ```
> NixOS VM tests run with set -o pipefail. Because grep -q exits immediately upon finding a match, it closes its end of the pipe. If switch-to-configuration attempts to write subsequent log lines (e.g., reporting that other units have started) into that closed pipe, it crashes with a SIGPIPE (exit code 1). pipefail then causes the entire test assertion to fail, masking grep's success.
>
> Interestingly, if you redirect the host command's output, the test passes on both branches:
> ```sh
> nix-build -A nixosTests.firewall-nftables --check > /dev/null
> ```
>
> Why > /dev/null fixes it:
> Redirecting the host's stdout away from a TTY changes the buffering behavior and timing of the Python test driver reading the QEMU serial console. This slight delay shifts the race condition just enough to allow switch-to-configuration to finish writing before grep closes the pipe.
>
> The proper fix for the test suite is to replace grep -qF with grep -F ... > /dev/null so the pipe remains open until the left-hand command naturally finishes.
