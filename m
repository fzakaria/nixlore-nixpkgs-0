From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: syncthingtray
Date: Wed, 09 Dec 2026 02:22:26 +0000
Message-ID: <599673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599673
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Steps to reproduce

- Build *syncthingtray* based off of https://github.com/NixOS/nixpkgs/commit/c8885d2a398f53541d10ffc942829889bb43c941

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/356589183

### Relevant log output

```console
error: Cannot build '/nix/store/3mwyzsxps8zp6jzxi6x3dvyqjhgpslcy-syncthingtray-2.1.7.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/phsa8mg92wpc8l866z8149k2zr0lyxjl-syncthingtray-2.1.7
       Last 25 log lines:
       > 5: 2026-12-09 02:17:58 INF Relay listener shutting down (id=dynamic+https://relays.syncthing.net/endpoint log.pkg=connections)
       > 5: 2026-12-09 02:17:58 WRN Service failed (error="Get \"https://relays.syncthing.net/endpoint\": dial tcp: lookup relays.syncthing.net on [::1]:53: read udp [::1]:38631->[::1]:53: read: connection refused" supervisor=listenerSupervisor@dynamic+https://relays.syncthing.net/endpoint service=dynamic+https://relays.syncthing.net/endpoint log.pkg=svcutil)
       > 5: 2026-12-09 02:17:59 INF Measured hashing performance (perf="2240.21 MB/s" log.pkg=syncthing)
       > 5:
       > 5: PASS   : WizardTests::cleanupTestCase()
       > 5: Totals: 5 passed, 0 failed, 0 skipped, 0 blacklisted, 41924ms
       > 5: ********* Finished testing of WizardTests *********
       > 5: Info: Received reply for: http://127.0.0.1:4001/rest/events?events=Starting,StateChanged,FolderRejected,FolderErrors,FolderSummary,FolderCompletion,FolderScanProgress,FolderPaused,FolderResumed,DeviceRejected,DeviceConnected,DeviceDisconnected,DevicePaused,DeviceResumed,ConfigSaved,LocalIndexUpdated,DownloadProgress&limit=1&timeout=60
       > 5: Info: Received reply for: http://127.0.0.1:4001/rest/events/disk?limit=25&events=LocalChangeDetected,RemoteChangeDetected&timeout=60
       > 5/5 Test #5: syncthingwidgets_run_wizard_tests ...   Passed   41.99 sec
       >
       > 80% tests passed, 1 tests failed out of 5
       >
       > Total Test time (real) =  49.33 sec
       >
       > The following tests FAILED:
       >          1 - syncthingconnector_run_tests (Failed)
       > Errors while running CTest
       > make[3]: *** [syncthingconnector/CMakeFiles/check.dir/build.make:73: syncthingconnector/CMakeFiles/check] Error 8
       > make[3]: Leaving directory '/build/source/build'
       > make[2]: *** [CMakeFiles/Makefile2:395: syncthingconnector/CMakeFiles/check.dir/all] Error 2
       > make[2]: Leaving directory '/build/source/build'
       > make[1]: *** [CMakeFiles/Makefile2:402: syncthingconnector/CMakeFiles/check.dir/rule] Error 2
       > make[1]: Leaving directory '/build/source/build'
       > make: *** [Makefile:182: check] Error 2
       For full logs, run:
         nix log /nix/store/3mwyzsxps8zp6jzxi6x3dvyqjhgpslcy-syncthingtray-2.1.7.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.7, NixOS, 26.11 (Zokor), 26.11.20261201.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/cl47dmvajbvx1b6sy9qw922cv61mwzy3-source`

### Notify maintainers

@doronbehar 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599673
