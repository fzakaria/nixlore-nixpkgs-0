From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shelfmark{,-frontend}: 1.2.1 -> 1.2.3
Date: Fri, 01 May 2026 18:03:04 +0000
Message-ID: <515487.c4360814071@nixpkgs.nixlore.dev>
In-Reply-To: <515487@nixpkgs.nixlore.dev>
References: <515487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515487#issuecomment-4360814071
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full log. Smells like an upstream issue?
```
vm-test-run-shelfmark-x86_64-linux> machine # [   15.381307] shelfmark[1233]: [2026-05-01 18:02:03 +0000] [1233] [INFO] Starting gunicorn 23.0.0
vm-test-run-shelfmark-x86_64-linux> machine # [   15.383639] shelfmark[1233]: [2026-05-01 18:02:03 +0000] [1233] [INFO] Listening at: http://0.0.0.0:8084 (1233)
vm-test-run-shelfmark-x86_64-linux> machine # [   15.385412] shelfmark[1233]: [2026-05-01 18:02:03 +0000] [1233] [INFO] Using worker: geventwebsocket.gunicorn.workers.GeventWebSocketWorker
vm-test-run-shelfmark-x86_64-linux> machine # [   15.390889] shelfmark[1246]: [2026-05-01 18:02:03 +0000] [1246] [INFO] Booting worker with pid: 1246
vm-test-run-shelfmark-x86_64-linux> machine # Connection to localhost (127.0.0.1) 8084 port [tcp/websnp] succeeded!
vm-test-run-shelfmark-x86_64-linux> machine: (finished: waiting for TCP port 8084 on localhost, in 1.10 seconds)
vm-test-run-shelfmark-x86_64-linux> subtest: Health endpoint responds
vm-test-run-shelfmark-x86_64-linux> machine: must succeed: curl --fail http://localhost:8084/api/health
vm-test-run-shelfmark-x86_64-linux> machine #   % Total    % Received % Xferd  Average Speed  Time    Time    Ti[   15.762973] shelfmark[1246]: [2026-05-01 18:02:03 +0000] [1246] [ERROR] Exception in worker process
vm-test-run-shelfmark-x86_64-linux> machine # [   15.764492] shelfmark[1246]: Traceback (most recent call last):
vm-test-run-shelfmark-x86_64-linux> machine # [   15.765607] shelfmark[1246]:   File "/nix/store/nqpplc68qhbxh8winjxf39hlyqmgh26h-python3.13-gunicorn-23.0.0/lib/python3.13/site-packages/gunicorn/arbiter.py", line 608, in spawn_worker
vm-test-run-shelfmark-x86_64-linux> machine # [   15.768035] shelfmark[1246]:     worker.init_process()
vm-test-run-shelfmark-x86_64-linux> machine # [   15.768942] shelfmark[1246]:     ~~~~~~~~~~~~~~~~~~~^^
vm-test-run-shelfmark-x86_64-linux> machine # me   Current
vm-test-run-shelfmark-x86_64-linux> machine #             [   15.772318] shelfmark[1246]:   File "/nix/store/nqpplc68qhbxh8winjxf39hlyqmgh26h-python3.13-gunicorn-23.0.0/lib/python3.13/site-packages/gunicorn/workers/ggevent.py", line 146, in init_process
vm-test-run-shelfmark-x86_64-linux> machine # [   15.774800] shelfmark[1246]:     super().init_process()
vm-test-run-shelfmark-x86_64-linux> machine # [   15.775705] shelfmark[1246]:     ~~~~~~~~~~~~~~~~~~~~^^
vm-test-run-shelfmark-x86_64-linux> machine # [   15.776618] shelfmark[1246]:   File "/nix/store/nqpplc68qhbxh8winjxf39hlyqmgh26h-python3.13-gunicorn-23.0.0/lib/python3.13/site-packages/gunicorn/workers/base.py", line 135, in init_process
vm-test-run-shelfmark-x86_64-linux> machine # [   15.779079] shelfmark[1246]:     self.load_wsgi()
vm-test-run-shelfmark-x86_64-linux> machine # [   15.779953] shelfmark[1246]:     ~~~~~~~~~~~~~~^^
vm-test-run-shelfmark-x86_64-linux> machine #                      D[   15.784124] shelfmark[1246]:   File "/nix/store/nqpplc68qhbxh8winjxf39hlyqmgh26h-python3.13-gunicorn-23.0.0/lib/python3.13/site-packages/gunicorn/workers/base.py", line 147, in load_wsgi
vm-test-run-shelfmark-x86_64-linux> machine # [   15.786541] shelfmark[1246]:     self.wsgi = self.app.wsgi()
vm-test-run-shelfmark-x86_64-linux> machine # [   15.787508] shelfmark[1246]:                 ~~~~~~~~~~~~~^^
vm-test-run-shelfmark-x86_64-linux> machine # [   15.788462] shelfmark[1246]:   File "/nix/store/nqpplc68qhbxh8winjxf39hlyqmgh26h-python3.13-gunicorn-23.0.0/lib/python3.13/site-packages/gunicorn/app/base.py", line 66, in wsgi
vm-test-run-shelfmark-x86_64-linux> machine # [   15.790787] shelfmark[1246]:     self.callable = self.load()
vm-test-run-shelfmark-x86_64-linux> machine # load  Upload  Total   S[   15.794145] shelfmark[1246]:                     ~~~~~~~~~^^
vm-test-run-shelfmark-x86_64-linux> machine # [   15.795109] shelfmark[1246]:   File "/nix/store/nqpplc68qhbxh8winjxf39hlyqmgh26h-python3.13-gunicorn-23.0.0/lib/python3.13/site-packages/gunicorn/app/wsgiapp.py", line 57, in load
vm-test-run-shelfmark-x86_64-linux> machine # [   15.797443] shelfmark[1246]:     return self.load_wsgiapp()
vm-test-run-shelfmark-x86_64-linux> machine # [   15.798374] shelfmark[1246]:            ~~~~~~~~~~~~~~~~~^^
vm-test-run-shelfmark-x86_64-linux> machine # [   15.799306] shelfmark[1246]:   File "/nix/store/nqpplc68qhbxh8winjxf39hlyqmgh26h-python3.13-gunicorn-23.0.0/lib/python3.13/site-packages/gunicorn/app/wsgiapp.py", line 47, in load_wsgiapp
vm-test-run-shelfmark-x86_64-linux> machine # [   15.803093] shelfmark[1246]:     return util.import_app(self.app_uri)
vm-test-run-shelfmark-x86_64-linux> machine # [   15.804175] shelfmark[1246]:            ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^
vm-test-run-shelfmark-x86_64-linux> machine # [   15.805244] shelfmark[1246]:   File "/nix/store/nqpplc68qhbxh8winjxf39hlyqmgh26h-python3.13-gunicorn-23.0.0/lib/python3.13/site-packages/gunicorn/util.py", line 370, in import_app
vm-test-run-shelfmark-x86_64-linux> machine # [   15.807560] shelfmark[1246]:     mod = importlib.import_module(module)
vm-test-run-shelfmark-x86_64-linux> machine # [   15.808639] shelfmark[1246]:   File "/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/importlib/__init__.py", line 88, in import_module
vm-test-run-shelfmark-x86_64-linux> machine # pent   Left   Speed
vm-test-run-shelfmark-x86_64-linux> machine # [   15.812629] shelfmark[1246]:     return _bootstrap._gcd_import(name[level:], package, level)
vm-test-run-shelfmark-x86_64-linux> machine # [   15.813981] shelfmark[1246]:            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
vm-test-run-shelfmark-x86_64-linux> machine # [   15.815349] shelfmark[1246]:   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
vm-test-run-shelfmark-x86_64-linux> machine # [   15.816707] shelfmark[1246]:   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
vm-test-run-shelfmark-x86_64-linux> machine # [   15.818126] shelfmark[1246]:   File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
vm-test-run-shelfmark-x86_64-linux> machine #   0      0   0      0 [   15.823167] shelfmark[1246]:   File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
vm-test-run-shelfmark-x86_64-linux> machine # [   15.824561] shelfmark[1246]:   File "<frozen importlib._bootstrap_external>", line 1019, in exec_module
vm-test-run-shelfmark-x86_64-linux> machine # [   15.826047] shelfmark[1246]:   File "<frozen importlib._bootstrap_external>", line 1157, in get_code
vm-test-run-shelfmark-x86_64-linux> machine # [   15.827488] shelfmark[1246]:   File "<frozen importlib._bootstrap_external>", line 1087, in source_to_code
vm-test-run-shelfmark-x86_64-linux> machine # [   15.828965] shelfmark[1246]:   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
vm-test-run-shelfmark-x86_64-linux> machine #   0      0      0 [   15.832232] shelfmark[1246]:   File "/nix/store/9ylmvj0m2rw0g6y747h6vdqzv4833ml8-shelfmark-1.2.2/libexec/shelfmark/main.py", line 366
vm-test-run-shelfmark-x86_64-linux> machine # [   15.834054] shelfmark[1246]:     except TypeError, ValueError:
vm-test-run-shelfmark-x86_64-linux> machine # [   15.835058] shelfmark[1246]:            ^^^^^^^^^^^^^^^^^^^^^
vm-test-run-shelfmark-x86_64-linux> machine # [   15.836037] shelfmark[1246]: SyntaxError: multiple exception types must be parenthesized
vm-test-run-shelfmark-x86_64-linux> machine # [   15.837330] shelfmark[1246]: [2026-05-01 18:02:03 +0000] [1246] [INFO] Worker exiting (pid: 1246)
vm-test-run-shelfmark-x86_64-linux> machine #      0                              0[   15.862916] shelfmark[1233]: [2026-05-01 18:02:03 +0000] [1233] [ERROR] Worker (pid:1246) exited with code 3
vm-test-run-shelfmark-x86_64-linux> machine # [   15.864889] shelfmark[1233]: [2026-05-01 18:02:03 +0000] [1233] [ERROR] Shutting down: Master
vm-test-run-shelfmark-x86_64-linux> machine # [   15.866417] shelfmark[1233]: [2026-05-01 18:02:03 +0000] [1233] [ERROR] Reason: Worker failed to boot.
vm-test-run-shelfmark-x86_64-linux> machine #
```
