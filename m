From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: 2025.9.0 -> 2026.10.0
Date: Sat, 24 Oct 2026 07:02:44 +0000
Message-ID: <511890.c6381219875@nixpkgs.nixlore.dev>
In-Reply-To: <511890@nixpkgs.nixlore.dev>
References: <511890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511890#issuecomment-6381219875
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update! Each major version is a headache so I'd rather have kept the intermediate version commit even if it requires temporarily including the lockfile, but I don't care too much, let's get this upgrade over with...

Unfortunately nixosTests.cryptpad fils to start the service?
```
vm-test-run-cryptpad> machine: waiting for TCP port 3000 on localhost
vm-test-run-cryptpad> machine # [    7.403067] cryptpad[741]: core:1: No logPath configured. Logging to file disabled
vm-test-run-cryptpad> machine # [    7.404526] cryptpad[740]: core:0: No logPath configured. Logging to file disabled
vm-test-run-cryptpad> machine # [    7.410736] cryptpad[741]: TypeError: Cannot read properties of null (reading 'core')
vm-test-run-cryptpad> machine # [    7.411325] cryptpad[741]:     at Object.startServers [as start] (/nix/store/cdni4nzdv94s1xria9hcnqdpz6rbyabf-cryptpad-2026.10.0/lib/node_modules/cryptpad/node_modules/cryptpad-server/build/core.js:9084:39)
vm-test-run-cryptpad> machine # [    7.412440] cryptpad[741]:     at process.<anonymous> (/nix/store/cdni4nzdv94s1xria9hcnqdpz6rbyabf-cryptpad-2026.10.0/lib/node_modules/cryptpad/node_modules/cryptpad-server/build/core.js:9200:17)
vm-test-run-cryptpad> machine # [    7.413493] cryptpad[741]:     at process.emit (node:events:514:28)
vm-test-run-cryptpad> machine # [    7.413934] cryptpad[741]:     at emit (node:internal/child_process:989:14)
vm-test-run-cryptpad> machine # [    7.414408] cryptpad[741]:     at process.processTicksAndRejections (node:internal/process/task_queues:91:21)
vm-test-run-cryptpad> machine # [    7.415120] cryptpad[740]: TypeError: Cannot read properties of null (reading 'core')
vm-test-run-cryptpad> machine # [    7.415628] cryptpad[740]:     at Object.startServers [as start] (/nix/store/cdni4nzdv94s1xria9hcnqdpz6rbyabf-cryptpad-2026.10.0/lib/node_modules/cryptpad/node_modules/cryptpad-server/build/core.js:9084:39)
vm-test-run-cryptpad> machine # [    7.416724] cryptpad[740]:     at process.<anonymous> (/nix/store/cdni4nzdv94s1xria9hcnqdpz6rbyabf-cryptpad-2026.10.0/lib/node_modules/cryptpad/node_modules/cryptpad-server/build/core.js:9200:17)
vm-test-run-cryptpad> machine # [    7.417794] cryptpad[740]:     at process.emit (node:events:514:28)
vm-test-run-cryptpad> machine # [    7.418239] cryptpad[740]:     at emit (node:internal/child_process:989:14)
vm-test-run-cryptpad> machine # [    7.418701] cryptpad[740]:     at process.processTicksAndRejections (node:internal/process/task_queues:91:21)
vm-test-run-cryptpad> machine # [    7.419707] cryptpad[741]: TERMINATING
vm-test-run-cryptpad> machine # [    7.420143] cryptpad[740]: TERMINATING
vm-test-run-cryptpad> machine # [    7.425103] cryptpad[693]: Child process stopped due to error.
vm-test-run-cryptpad> machine # [    7.425568] cryptpad[693]: 1
vm-test-run-cryptpad> machine # [    7.429211] systemd[1]: cryptpad.service: Main process exited, code=exited, status=1/FAILURE
vm-test-run-cryptpad> machine # [    7.429931] systemd[1]: cryptpad.service: Failed with result 'exit-code'.
```
(I'm not exactly on your commit but cherry-picked it, might be a nodejs change or something else if it works for you)

If you haven't looked at it yet I'll try to check later this week
