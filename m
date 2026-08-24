From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/immich: add immich-admin wrapper
Date: Mon, 24 Aug 2026 11:34:14 +0000
Message-ID: <451949.c5394616318@nixpkgs.nixlore.dev>
In-Reply-To: <451949@nixpkgs.nixlore.dev>
References: <451949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451949#issuecomment-5394616318
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 At least for me the tests are still hanging and don't finish, even with containers.

```
container-test-run-immich-nixos> subtest: Test immich-admin
container-test-run-immich-nixos> machine: must succeed: echo admin2 | immich-admin reset-admin-password
container-test-run-immich-nixos> machine # [ 7613.237967] machine systemd[1]: Starting [systemd-run] /nix/store/y7nv35wqz59dp6hc5yn9jr51l6vlsgj2-immich-3.1.0/bin/immich-admin reset-admin-password...
container-test-run-immich-nixos> machine # [ 7613.294869] machine systemd[1]: Started [systemd-run] /nix/store/y7nv35wqz59dp6hc5yn9jr51l6vlsgj2-immich-3.1.0/bin/immich-admin reset-admin-password.
container-test-run-immich-nixos> machine # [ 7635.807821] machine immich[399]: [Nest] 399  - 08/24/2026, 11:21:42 AM     LOG [Microservices:MachineLearningRepository] Machine learning server became healthy (http://localhost:3003).
container-test-run-immich-nixos> machine # [ 7817.483482] machine redis[307]: 10 changes in 300 seconds. Saving...
container-test-run-immich-nixos> machine # [ 7817.489889] machine redis[307]: Background saving started by pid 656
container-test-run-immich-nixos> machine # [ 7817.499858] machine redis[656]: BGSAVE done, 51 keys saved, 0 keys skipped, 5213 bytes written.
container-test-run-immich-nixos> machine # [ 7817.507120] machine redis[656]: DB saved on disk
container-test-run-immich-nixos> machine # [ 7817.510064] machine redis[656]: Fork CoW for RDB: current 0 MB, peak 0 MB, average 0 MB
container-test-run-immich-nixos> machine # [ 7817.590671] machine redis[307]: Background saving terminated with success
container-test-run-immich-nixos> machine # [ 7826.237259] machine postgres[362]: [362] LOG:  checkpoint starting: time
container-test-run-immich-nixos> machine # [ 7914.916786] machine machine-learning[421]: [2026-08-24 11:26:21 +0000] [421] [INFO] Shutting down
container-test-run-immich-nixos> machine # [ 7915.019354] machine machine-learning[421]: [2026-08-24 11:26:21 +0000] [421] [INFO] Waiting for application shutdown.
container-test-run-immich-nixos> machine # [ 7915.255950] machine machine-learning[421]: [2026-08-24 11:26:21 +0000] [421] [INFO] Application shutdown complete.
container-test-run-immich-nixos> machine # [ 7915.256292] machine machine-learning[421]: [2026-08-24 11:26:21 +0000] [421] [INFO] Finished server process [421]
container-test-run-immich-nixos> machine # [ 7915.283644] machine machine-learning[390]: [2026-08-24 11:26:21 +0000] [390] [WARNING] Worker (pid:421) was sent SIGINT!
container-test-run-immich-nixos> machine # [ 7915.305056] machine machine-learning[662]: [2026-08-24 11:26:21 +0000] [662] [INFO] Booting worker with pid: 662
container-test-run-immich-nixos> machine # [ 7915.309305] machine machine-learning[390]: [2026-08-24 11:26:21 +0000] [390] [ERROR] Control server error: [Errno 13] Permission denied: '/var/empty/.gunicorn'
container-test-run-immich-nixos> machine # [ 7917.297114] machine machine-learning[662]: [2026-08-24 11:26:23 +0000] [662] [INFO] Started server process [662]
container-test-run-immich-nixos> machine # [ 7917.297114] machine machine-learning[662]: [2026-08-24 11:26:23 +0000] [662] [INFO] Waiting for application startup.
container-test-run-immich-nixos> machine # [ 7917.298275] machine machine-learning[662]: [2026-08-24 11:26:23 +0000] [662] [INFO] Application startup complete.
container-test-run-immich-nixos> machine # [ 8095.590177] machine postgres[362]: [362] LOG:  checkpoint complete: wrote 13406 buffers (81.8%), wrote 3 SLRU buffers; 0 WAL file(s) added, 0 removed, 9 recycled; write=269.248 s, sync=0.040 s, total=269.354 s; sync files=875, longest=0.007 s, average=0.001 s; distance=148257 kB, estimate=148257 kB; lsn=0/A82E778, redo lsn=0/A82E6E8
container-test-run-immich-nixos> machine # [ 8118.478779] machine redis[307]: 10 changes in 300 seconds. Saving...
container-test-run-immich-nixos> machine # [ 8118.480218] machine redis[307]: Background saving started by pid 676
container-test-run-immich-nixos> machine # [ 8118.484608] machine redis[676]: BGSAVE done, 49 keys saved, 0 keys skipped, 5075 bytes written.
container-test-run-immich-nixos> machine # [ 8118.490882] machine redis[676]: DB saved on disk
container-test-run-immich-nixos> machine # [ 8118.492610] machine redis[676]: Fork CoW for RDB: current 0 MB, peak 0 MB, average 0 MB
container-test-run-immich-nixos> machine # [ 8118.580704] machine redis[307]: Background saving terminated with success
```
