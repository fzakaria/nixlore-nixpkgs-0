From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] n8n: 2.32.6 -> 2.33.7
Date: Sun, 09 Aug 2026 11:11:04 +0000
Message-ID: <550721.c5231199898@nixpkgs.nixlore.dev>
In-Reply-To: <550721@nixpkgs.nixlore.dev>
References: <550721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550721#issuecomment-5231199898
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did not notice that. How did you check it?

run `nix build .#n8n.passthru.tests`.

and when I run it I get (despite potentially mislead)
```
machine_simple # [   40.942039] n8n[682]: Task runner has restarted 5 times within 0.037 seconds. This is an abnormally high restart rate that suggests a bug or other issue is preventing your runner process from starting up. If this issues persists, please file a report at: https://github.com/n8n-io/n8n/issues
machine_simple # [   40.944163] n8n[682]: Error: Task runner has restarted 5 times within 0.037 seconds. This is an abnormally high restart rate that suggests a bug or other issue is preventing your runner process from starting up. If this issues persists, please file a report at: https://github.com/n8n-io/n8n/issues
machine_simple # [   40.946299] n8n[682]:     at JsTaskRunnerProcess.<anonymous> (/nix/store/4pc237hhp31xslv59g03kykpdyc1fj2b-n8n-2.33.7/lib/n8n/packages/cli/dist/task-runners/task-runner-process-restart-loop-detector.js:20:52)
machine_simple # [   40.947845] n8n[682]:     at JsTaskRunnerProcess.emit (node:events:521:24)
machine_simple # [   40.948508] n8n[682]:     at JsTaskRunnerProcess.emit (/nix/store/4pc237hhp31xslv59g03kykpdyc1fj2b-n8n-2.33.7/lib/n8n/packages/@n8n/backend-common/dist/typed-emitter.js:20:22)
machine_simple # [   40.949854] n8n[682]:     at JsTaskRunnerProcess.onProcessExit (/nix/store/4pc237hhp31xslv59g03kykpdyc1fj2b-n8n-2.33.7/lib/n8n/packages/cli/dist/task-runners/task-runner-process-base.js:113:14)
machine_simple # [   40.951286] n8n[682]:     at onExit (/nix/store/4pc237hhp31xslv59g03kykpdyc1fj2b-n8n-2.33.7/lib/n8n/packages/cli/dist/task-runners/task-runner-process-base.js:142:26)
machine_simple # [   40.954085] n8n[682]:     at ChildProcess.<anonymous> (/nix/store/4pc237hhp31xslv59g03kykpdyc1fj2b-n8n-2.33.7/lib/n8n/packages/cli/dist/task-runners/task-runner-process-base.js:149:21)
machine_simple # [   40.955502] n8n[682]:     at ChildProcess.emit (node:events:509:28)
machine_simple # [   40.956146] n8n[682]:     at Process.ChildProcess._handle.onexit (node:internal/child_process:293:12)
machine_simple # [   40.957019] n8n[682]:     at onErrorNT (node:internal/child_process:508:16)
machine_simple # [   40.957671] n8n[682]:     at processTicksAndRejections (node:internal/process/task_queues:90:21)
machine_simple # [   40.958519] n8n[682]: Failed to start Python task runner in internal mode. because Python 3 is missing from this system. Launching a Python runner in internal mode is intended only for debugging and is not recommended for production. Users are encouraged to deploy in external mode. See: https://docs.n8n.io/hosting/configuration/task-runners/#setting-up-externa>
machine_simple # [   40.962611] n8n[682]: There are deprecations related to your n8n setup. Please take the recommended actions to update your configuration:
machine_simple # [   40.963733] n8n[682]:  - N8N_UNVERIFIED_PACKAGES_ENABLED -> The default for this variable will change to `false` in a future version. Set it to `true` explicitly to keep installing unverified community packages.
machine_simple # [   40.965332] n8n[682]:  - N8N_RUNNERS_TASK_TIMEOUT -> The default for this variable will be reduced from 300 (5 minutes) to 60 (1 minute) in a future version. Set it explicitly to keep your current task timeout.
machine_simple # [   40.966943] n8n[682]:  - N8N_COMPRESSION_NODE_MAX_DECOMPRESSED_SIZE_BYTES -> The default for this variable will be reduced from 2 GiB to 256 MiB in a future version. Set it explicitly to keep your current limit.
machine_simple # [   40.968554] n8n[682]:  - N8N_COMPRESSION_NODE_MAX_ZIP_ENTRIES -> The default for this variable will be reduced from 5000 to 1000 in a future version. Set it explicitly to keep your current limit.
machine_simple # [   40.970077] n8n[682]:  - Running n8n outside a container is deprecated. Future versions will require running n8n via the official Docker image. See https://docs.n8n.io/deploy/host-n8n/install-options/install-with-docker
```
so somehow runner is configured internal mode while test config file expects to run in external mode?
