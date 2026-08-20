From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: scion: passthru test / NixOS test `scion-freestanding-deployment` fails after recent bump
Date: Thu, 20 Aug 2026 04:55:28 +0000
Message-ID: <554594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554594
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Ever since I bumped `scion` to version 15.1 on #551948, [nixos/tests/scion/freestanding-deployment](https://github.com/NixOS/nixpkgs/tree/master/nixos/tests/scion/freestanding-deployment ) no longer passes.

I was convinced that I had successfully run `scion`’s passthru test (which is the same as the aforementioned NixOS test, [freestanding-deployment](https://github.com/NixOS/nixpkgs/tree/master/nixos/tests/scion/freestanding-deployment), but must have been confused by a cached negative value with no output. Or something :suspect:.

For the sake of transparency, I *think* I run  a variation of `nix run` / `build` / `eval` `.#scion.passthru.tests.scion-freestanding-deployment`, (note the absence of `-vL`), which must have failed the first time, but not a second or third time, or so I gathered.  I was experiencing also some random build test fails (that got fixed later), so I think I was confused. At any rate, I completely forgot to run (and tick) the NixOS test.

Note that I’m not writing this as an excuse, but just trying to understand *how* I got to mess it up, so that it doesn’t happen again. I’m truly sorry, though.

Well, now it’s broken, and it can be seen on Hydra: https://hydra.nixos.org/job/nixos/unstable/nixos.tests.scion-freestanding-deployment.x86_64-linux/all

### Steps to reproduce
```bash
nix build nixpkgs#scion.passthru.tests.scion-freestanding-deployment
```
or
```bash
nix run nixpkgs#nixosTests.scion-freestanding-deployment
```
### Expected behaviour

Test should pass, as was passing before #551948 got merged.

### Screenshots

_No response_

### Relevant log output
```console
❯ nix build nixpkgs#scion.passthru.tests.scion-freestanding-deployment
error: Cannot build '/nix/store/w9fzs0fpbz6lha7yjcshnc5rbnijdywm-vm-test-run-scion-test.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/c8rk6a1v5cas1lx3ckzdk7wx8xs1cybg-vm-test-run-scion-test
       Last 25 log lines:
       > scion02 # [  117.037704] scion-control[592]: 2026-08-20 04:32:13.202252+0000       INFO       beaconing/originator.go:122  Unable to originate on interface        {"debug_id": "6e1469ce", "egress_interface": 3, "err": {"msg": "getting beacon sender", "cause": {"msg": "creating grpc sender", "cause": {"msg": "dialing gRPC conn", "cause": {"msg": "resolving SVC address", "cause": "context deadline exceeded", "stacktrace": ["github.com/scionproto/scion/pkg/grpc.(*QUICDialer).Dial github.com/scionproto/scion/pkg/grpc/dialer.go:152", "github.com/scionproto/scion/control/beaconing/grpc.(*BeaconSenderFactory).NewSender github.com/scionproto/scion/control/beaconing/grpc/beacon_sender.go:51", "github.com/scionproto/scion/control/beaconing/happy.(*BeaconSenderFactory).NewSender github.com/scionproto/scion/control/beaconing/happy/sender.go:47", "github.com/scionproto/scion/control/beaconing.(*beaconOriginator).originateBeacon github.com/scionproto/scion/control/beaconing/originator.go:178", "github.com/scionproto/scion/control/beaconing.(*Originator).originateBeacons.func2 github.com/scionproto/scion/control/beaconing/originator.go:121", "sync.(*WaitGroup).Go.func1 sync/waitgroup.go:258"]}}}, "waited_for": "4.987364874s"}}
       > scion01 # Error: no path found
       > scion05 # [  118.038277] scion-ip-gateway[590]: 2026-08-20 04:32:14.074039+0000     INFO            control/watcher.go:196  Failed to discover remote gateways      {"debug_id": "1d5061d6", "remote": "42-ffaa:1:4", "err": [{"msg": "no path available", "stacktrace": ["github.com/scionproto/scion/gateway/control/connect.Discoverer.Gateways github.com/scionproto/scion/gateway/control/connect/discoverer.go:46", "github.com/scionproto/scion/pkg/connect/happy.Call0[...].Invoke github.com/scionproto/scion/pkg/connect/happy/happy.go:42", "github.com/scionproto/scion/pkg/connect/happy.Happy[...].func1 github.com/scionproto/scion/pkg/connect/happy/happy.go:133", "sync.(*WaitGroup).Go.func1 sync/waitgroup.go:258"]}, {"msg": "no path available", "stacktrace": ["github.com/scionproto/scion/gateway/control/grpc.Discoverer.Gateways github.com/scionproto/scion/gateway/control/grpc/discoverer.go:39", "github.com/scionproto/scion/pkg/connect/happy.Call0[...].Invoke github.com/scionproto/scion/pkg/connect/happy/happy.go:42", "github.com/scionproto/scion/pkg/connect/happy.Happy[...].func2 github.com/scionproto/scion/pkg/connect/happy/happy.go:157", "sync.(*WaitGroup).Go.func1 sync/waitgroup.go:258"]}]}
       > scion01 # Error: no path found
       > scion01: output:
       > !!! Traceback (most recent call last):
       > !!!   File "<string>", line 38, in <module>
       > !!!     succeed("/nix/store/9j00zwyn43w79ym834yfxxdq6mz6nkvm-ping-all-scion.sh >&2")
       > !!!   File "<string>", line 14, in succeed
       > !!!     i.succeed(command)
       > !!! 
       > !!! RequestedAssertionFailed: command `/nix/store/9j00zwyn43w79ym834yfxxdq6mz6nkvm-ping-all-scion.sh >&2` failed (exit code 1)
       > cleanup
       > kill QemuMachine (pid 45)
       > scion01 # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14)
       > scion04 # [  118.486478] scion-ip-gateway[588]: 2026-08-20 04:32:14.262858+0000 INFO            control/watcher.go:196  Failed to discover remote gateways      {"debug_id": "c1c149f2", "remote": "42-ffaa:1:5", "err": [{"msg": "no path available", "stacktrace": ["github.com/scionproto/scion/gateway/control/connect.Discoverer.Gateways github.com/scionproto/scion/gateway/control/connect/discoverer.go:46", "github.com/scionproto/scion/pkg/connect/happy.Call0[...].Invoke github.com/scionproto/scion/pkg/connect/happy/happy.go:42", "github.com/scionproto/scion/pkg/connect/happy.Happy[...].func1 github.com/scionproto/scion/pkg/connect/happy/happy.go:133", "sync.(*WaitGroup).Go.func1 sync/waitgroup.go:258"]}, {"msg": "no path available", "stacktrace": ["github.com/scionproto/scion/gateway/control/grpc.Discoverer.Gateways github.com/scionproto/scion/gateway/control/grpc/discoverer.go:39", "github.com/scionproto/scion/pkg/connect/happy.Call0[...].Invoke github.com/scionproto/scion/pkg/connect/happy/happy.go:42", "github.com/scionproto/scion/pkg/connect/happy.Happy[...].func2 github.com/scionproto/scion/pkg/connect/happy/happy.go:157", "sync.(*WaitGroup).Go.func1 sync/waitgroup.go:258"]}]}
       > kill QemuMachine (pid 67)
       > scion02 # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14)
       > kill QemuMachine (pid 90)
       > scion03 # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14)
       > kill QemuMachine (pid 112)
       > scion04 # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14)
       > kill QemuMachine (pid 133)
       > scion05 # qemu-system-x86_64: terminating on signal 15 from pid 39 (/nix/store/3n4qphl9s728sz8frmpqqrv9b1m87g68-python3-3.14.7/bin/python3.14)
       > (finished: cleanup, in 0.25 seconds)
       For full logs, run:
         nix log /nix/store/w9fzs0fpbz6lha7yjcshnc5rbnijdywm-vm-test-run-scion-test.drv
```
### Additional context

:hurtrealbad:

I’m digging into https://github.com/NixOS/nixpkgs/tree/master/nixos/tests/scion/freestanding-deployment trying to understand it, hoping to be able to fix it, but I’m probably going to need some help. Or we could revert the version bump, as a last resort.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.0, NixOS, 26.11 (Zokor), 26.11.20260818.0ae2bc1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/1pnpkw85m9jyaxj982rvvxdb3klqpjrc-source`

### Notify maintainers

Ping @sarcasticadmin @MatthewCroughan @eljamm @ethancedwards8 @phanirithvij @Prince213
also @stepbrobd.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/554594
