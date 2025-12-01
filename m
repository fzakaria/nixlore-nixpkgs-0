From: "Bert-Proesmans" <Bert-Proesmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] windmill: 1.549.1 -> 1.587.0
Date: Mon, 01 Dec 2025 14:32:56 +0000
Message-ID: <449335.c3596855285@nixpkgs.nixlore.dev>
In-Reply-To: <449335@nixpkgs.nixlore.dev>
References: <449335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449335#issuecomment-3596855285
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

weird offborg result on platform aarch64-linux though;
```
!!! Test "Server smoketest" failed with error: "unit "windmill.target" is inactive and there are no pending jobs"
!!! Traceback (most recent call last):
!!!   File "<string>", line 5, in <module>
!!!     windmill.wait_for_unit("windmill.target")
!!! 
!!! RequestedAssertionFailed: unit "windmill.target" is inactive and there are no pending jobs
```
Looks like the windmill services fail to start on postgres dependency. But postgres starts and runs just fine after the windmill unit start-failures 🤔

EDIT; My deduction is the aarch64 runner does not get enough cpu allocation to launch postgres before unit start-timeout hits. This makes the test result invalid (not a functional test result).

The windmill units could probably use a restart and timeout configuration too. That way slow machines eventually still end up in the desired state.

EDIT EDIT; This is a dependency failure (postgres.target is required by windmill units). "Restart" configuration on windmill units has no effect here. The only thing to do is force restart postgresql.service skipping failure state (see snippet below) or manually attempt to restart windmill units from the test script.

The core issue is the runner not having enough CPU time available, **maybe best to just not return any test derivation on arm platforms?**
```diff
# nixos/tests/windmill/api-integration.nix
systemd.services = {
+          postgresql = {
+            # Low performance machines (for example OfBorg aarch64-linux) have trouble booting postgresql.
+            # RestartMode=direct sets postgresql.service state to "activating" on error instead of going through the "failed" state.
+            # The "failed" state causes requiredBy units to fail their startjob and/or stops requiredBy units.
+            serviceConfig.RestartMode = "direct";
+         };
```
Related; https://github.com/systemd/systemd/issues/1312
