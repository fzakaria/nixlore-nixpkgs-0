From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] romm: init at 5.1.0; nixos/romm: init
Date: Mon, 03 Aug 2026 12:25:03 +0000
Message-ID: <547607.c5166270698@nixpkgs.nixlore.dev>
In-Reply-To: <547607@nixpkgs.nixlore.dev>
References: <547607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547607#issuecomment-5166270698
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After updating my system, RomM started to crash in a loop with
```
août 03 14:13:58 aero-server systemd[1]: Starting RomM ROM manager...
░░ Subject: A start job for unit romm.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit romm.service has begun execution.
░░ 
░░ The job identifier is 34050307.
août 03 14:14:00 aero-server romm-startup[1845488]: INFO:          [RomM][startup][2026-08-03 14:14:00] Running startup tasks
août 03 14:14:00 aero-server romm-startup[1845488]: INFO:          [RomM][startup][2026-08-03 14:14:00] Initializing cache with fixtures d>
août 03 14:14:00 aero-server romm-startup[1845488]: INFO:          [RomM][startup][2026-08-03 14:14:00] Startup tasks completed
août 03 14:14:01 aero-server systemd[1]: Started RomM ROM manager.
░░ Subject: A start job for unit romm.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit romm.service has finished successfully.
░░ 
░░ The job identifier is 34050307.
août 03 14:14:01 aero-server romm[1845516]: [2026-08-03 14:14:01 +0200] [1845516] [INFO] Starting gunicorn 26.0.0
août 03 14:14:01 aero-server romm[1845516]: [2026-08-03 14:14:01 +0200] [1845516] [INFO] Listening at: http://0.0.0.0:8149 (1845516)
août 03 14:14:01 aero-server romm[1845516]: [2026-08-03 14:14:01 +0200] [1845516] [INFO] Using worker: uvicorn_worker.UvicornWorker
août 03 14:14:01 aero-server romm[1845522]: [2026-08-03 14:14:01 +0200] [1845522] [INFO] Booting worker with pid: 1845522
août 03 14:14:01 aero-server romm[1845525]: [2026-08-03 14:14:01 +0200] [1845525] [INFO] Booting worker with pid: 1845525
août 03 14:14:01 aero-server romm[1845516]: [2026-08-03 14:14:01 +0200] [1845516] [INFO] Control socket listening at /var/lib/romm/.gunico>
août 03 14:14:02 aero-server romm[1845522]: ERROR:          [RomM][glogging][2026-08-03 14:14:02] Exception in worker process
août 03 14:14:02 aero-server romm[1845522]: Traceback (most recent call last):
août 03 14:14:02 aero-server romm[1845522]:   File "/nix/store/kfbl76lsp7i498am5zawjrkf7jrn4894-python3-3.14.6-env/lib/python3.14/site-pac>
août 03 14:14:02 aero-server romm[1845522]:     worker.init_process()
août 03 14:14:02 aero-server romm[1845522]:     ~~~~~~~~~~~~~~~~~~~^^
août 03 14:14:02 aero-server romm[1845522]:   File "/nix/store/kfbl76lsp7i498am5zawjrkf7jrn4894-python3-3.14.6-env/lib/python3.14/site-pac>
août 03 14:14:02 aero-server romm[1845522]:     self.load_wsgi()
août 03 14:14:02 aero-server romm[1845522]:     ~~~~~~~~~~~~~~^^
août 03 14:14:02 aero-server romm[1845522]:   File "/nix/store/kfbl76lsp7i498am5zawjrkf7jrn4894-python3-3.14.6-env/lib/python3.14/site-pac>
août 03 14:14:02 aero-server romm[1845522]:     self.wsgi = self.app.wsgi()
août 03 14:14:02 aero-server romm[1845522]:                 ~~~~~~~~~~~~~^^
août 03 14:14:02 aero-server romm[1845522]:   File "/nix/store/kfbl76lsp7i498am5zawjrkf7jrn4894-python3-3.14.6-env/lib/python3.14/site-pac>
août 03 14:14:02 aero-server romm[1845522]:     self.callable = self.load()
août 03 14:14:02 aero-server romm[1845522]:                     ~~~~~~~~~^^
août 03 14:14:02 aero-server romm[1845522]:   File "/nix/store/kfbl76lsp7i498am5zawjrkf7jrn4894-python3-3.14.6-env/lib/python3.14/site-pac>
août 03 14:14:02 aero-server romm[1845522]:     return self.load_wsgiapp()
août 03 14:14:02 aero-server romm[1845522]:            ~~~~~~~~~~~~~~~~~^^
août 03 14:14:02 aero-server romm[1845522]:   File "/nix/store/kfbl76lsp7i498am5zawjrkf7jrn4894-python3-3.14.6-env/lib/python3.14/site-pac>
août 03 14:14:02 aero-server romm[1845522]:     return util.import_app(self.app_uri)
août 03 14:14:02 aero-server romm[1845522]:            ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^
août 03 14:14:02 aero-server romm[1845522]:   File "/nix/store/kfbl76lsp7i498am5zawjrkf7jrn4894-python3-3.14.6-env/lib/python3.14/site-pac>
août 03 14:14:02 aero-server romm[1845522]:     mod = importlib.import_module(module)
août 03 14:14:02 aero-server romm[1845522]:   File "/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__>
août 03 14:14:02 aero-server romm[1845522]:     return _bootstrap._gcd_import(name[level:], package, level)
août 03 14:14:02 aero-server romm[1845522]:            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
août 03 14:14:02 aero-server romm[1845522]:   File "<frozen importlib._bootstrap>", line 1406, in _gcd_import
août 03 14:14:02 aero-server romm[1845522]:   File "<frozen importlib._bootstrap>", line 1371, in _find_and_load
août 03 14:14:02 aero-server romm[1845522]:   File "<frozen importlib._bootstrap>", line 1342, in _find_and_load_unlocked
août 03 14:14:02 aero-server romm[1845522]:   File "<frozen importlib._bootstrap>", line 938, in _load_unlocked
août 03 14:14:02 aero-server romm[1845522]:   File "<frozen importlib._bootstrap_external>", line 759, in exec_module
août 03 14:14:02 aero-server romm[1845522]:   File "<frozen importlib._bootstrap>", line 491, in _call_with_frames_removed
août 03 14:14:02 aero-server romm[1845522]:   File "/nix/store/3rf9rdmm9wbs1pl0sd4w3qy5d01kh1cb-romm-5.1.0/share/romm/backend/main.py", li>
août 03 14:14:02 aero-server romm[1845522]:     add_pagination(app)
août 03 14:14:02 aero-server romm[1845522]:     ~~~~~~~~~~~~~~^^^^^
août 03 14:14:02 aero-server romm[1845522]:   File "/nix/store/kfbl76lsp7i498am5zawjrkf7jrn4894-python3-3.14.6-env/lib/python3.14/site-pac>
août 03 14:14:02 aero-server romm[1845522]:     _add_pagination(parent)
août 03 14:14:02 aero-server romm[1845522]:     ~~~~~~~~~~~~~~~^^^^^^^^
août 03 14:14:02 aero-server romm[1845522]:   File "/nix/store/kfbl76lsp7i498am5zawjrkf7jrn4894-python3-3.14.6-env/lib/python3.14/site-pac>
août 03 14:14:02 aero-server romm[1845522]:     _update_route(route)
août 03 14:14:02 aero-server romm[1845522]:     ~~~~~~~~~~~~~^^^^^^^
août 03 14:14:02 aero-server romm[1845522]:   File "/nix/store/kfbl76lsp7i498am5zawjrkf7jrn4894-python3-3.14.6-env/lib/python3.14/site-pac>
août 03 14:14:02 aero-server romm[1845522]:     route.body_field = _bet_body_field(route)
août 03 14:14:02 aero-server romm[1845522]:                        ~~~~~~~~~~~~~~~^^^^^^^
août 03 14:14:02 aero-server romm[1845522]:   File "/nix/store/kfbl76lsp7i498am5zawjrkf7jrn4894-python3-3.14.6-env/lib/python3.14/site-pac>
août 03 14:14:02 aero-server romm[1845522]:     return get_body_field(
août 03 14:14:02 aero-server romm[1845522]:         body_params=get_flat_body_params(route.dependant),
août 03 14:14:02 aero-server romm[1845522]:         name=route.unique_id,
août 03 14:14:02 aero-server romm[1845522]:         embed_body_fields=route._embed_body_fields,
août 03 14:14:02 aero-server romm[1845522]:     )
août 03 14:14:02 aero-server romm[1845522]: TypeError: get_body_field() got an unexpected keyword argument 'body_params'
août 03 14:14:02 aero-server romm[1845522]: get_body_field() got an unexpected keyword argument 'body_params'
août 03 14:14:02 aero-server romm[1845522]: INFO:          [RomM][glogging][2026-08-03 14:14:02] Worker exiting (pid: 1845522)
août 03 14:14:02 aero-server romm[1845525]: ERROR:          [RomM][glogging][2026-08-03 14:14:02] Exception in worker process
août 03 14:14:02 aero-server romm[1845525]: Traceback (most recent call last):
août 03 14:14:02 aero-server romm[1845525]:   File "/nix/store/kfbl76lsp7i498am5zawjrkf7jrn4894-python3-3.14.6-env/lib/python3.14/site-pac>
août 03 14:14:02 aero-server romm[1845525]:     worker.init_process()
août 03 14:14:02 aero-server romm[1845525]:     ~~~~~~~~~~~~~~~~~~~^^
août 03 14:14:02 aero-server romm[1845525]:   File "/nix/store/kfbl76lsp7i498am5zawjrkf7jrn4894-python3-3.14.6-env/lib/python3.14/site-pac>
août 03 14:14:02 aero-server romm[1845525]:     self.load_wsgi()
août 03 14:14:02 aero-server romm[1845525]:     ~~~~~~~~~~~~~~^^
août 03 14:14:02 aero-server romm[1845525]:   File "/nix/store/kfbl76lsp7i498am5zawjrkf7jrn4894-python3-3.14.6-env/lib/python3.14/site-pac>
août 03 14:14:02 aero-server romm[1845525]:     self.wsgi = self.app.wsgi()
août 03 14:14:02 aero-server romm[1845525]:                 ~~~~~~~~~~~~~^^
août 03 14:14:02 aero-server romm[1845525]:   File "/nix/store/kfbl76lsp7i498am5zawjrkf7jrn4894-python3-3.14.6-env/lib/python3.14/site-pac>
août 03 14:14:02 aero-server romm[1845525]:     self.callable = self.load()
août 03 14:14:02 aero-server romm[1845525]:                     ~~~~~~~~~^^
août 03 14:14:02 aero-server romm[1845525]:   File "/nix/store/kfbl76lsp7i498am5zawjrkf7jrn4894-python3-3.14.6-env/lib/python3.14/site-pac>
août 03 14:14:02 aero-server romm[1845525]:     return self.load_wsgiapp()
août 03 14:14:02 aero-server romm[1845525]:            ~~~~~~~~~~~~~~~~~^^
août 03 14:14:02 aero-server romm[1845525]:   File "/nix/store/kfbl76lsp7i498am5zawjrkf7jrn4894-python3-3.14.6-env/lib/python3.14/site-pac>
août 03 14:14:02 aero-server romm[1845525]:     return util.import_app(self.app_uri)
août 03 14:14:02 aero-server romm[1845525]:            ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^
août 03 14:14:02 aero-server romm[1845525]:   File "/nix/store/kfbl76lsp7i498am5zawjrkf7jrn4894-python3-3.14.6-env/lib/python3.14/site-pac>
août 03 14:14:02 aero-server romm[1845525]:     mod = importlib.import_module(module)
août 03 14:14:02 aero-server romm[1845525]:   File "/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__>
août 03 14:14:02 aero-server romm[1845525]:     return _bootstrap._gcd_import(name[level:], package, level)
août 03 14:14:02 aero-server romm[1845525]:            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
août 03 14:14:02 aero-server romm[1845525]:   File "<frozen importlib._bootstrap>", line 1406, in _gcd_import
août 03 14:14:02 aero-server romm[1845525]:   File "<frozen importlib._bootstrap>", line 1371, in _find_and_load
août 03 14:14:02 aero-server romm[1845525]:   File "<frozen importlib._bootstrap>", line 1342, in _find_and_load_unlocked
août 03 14:14:02 aero-server romm[1845525]:   File "<frozen importlib._bootstrap>", line 938, in _load_unlocked
août 03 14:14:02 aero-server romm[1845525]:   File "<frozen importlib._bootstrap_external>", line 759, in exec_module
août 03 14:14:02 aero-server romm[1845525]:   File "<frozen importlib._bootstrap>", line 491, in _call_with_frames_removed
août 03 14:14:02 aero-server romm[1845525]:   File "/nix/store/3rf9rdmm9wbs1pl0sd4w3qy5d01kh1cb-romm-5.1.0/share/romm/backend/main.py", li>
août 03 14:14:02 aero-server romm[1845525]:     add_pagination(app)
août 03 14:14:02 aero-server romm[1845525]:     ~~~~~~~~~~~~~~^^^^^
août 03 14:14:02 aero-server romm[1845525]:   File "/nix/store/kfbl76lsp7i498am5zawjrkf7jrn4894-python3-3.14.6-env/lib/python3.14/site-pac>
août 03 14:14:02 aero-server romm[1845525]:     _add_pagination(parent)
août 03 14:14:02 aero-server romm[1845525]:     ~~~~~~~~~~~~~~~^^^^^^^^
août 03 14:14:02 aero-server romm[1845525]:   File "/nix/store/kfbl76lsp7i498am5zawjrkf7jrn4894-python3-3.14.6-env/lib/python3.14/site-pac>
août 03 14:14:02 aero-server romm[1845525]:     _update_route(route)
août 03 14:14:02 aero-server romm[1845525]:     ~~~~~~~~~~~~~^^^^^^^
août 03 14:14:02 aero-server romm[1845525]:   File "/nix/store/kfbl76lsp7i498am5zawjrkf7jrn4894-python3-3.14.6-env/lib/python3.14/site-pac>
août 03 14:14:02 aero-server romm[1845525]:     route.body_field = _bet_body_field(route)
août 03 14:14:02 aero-server romm[1845525]:                        ~~~~~~~~~~~~~~~^^^^^^^
août 03 14:14:02 aero-server romm[1845525]:   File "/nix/store/kfbl76lsp7i498am5zawjrkf7jrn4894-python3-3.14.6-env/lib/python3.14/site-pac>
août 03 14:14:02 aero-server romm[1845525]:     return get_body_field(
août 03 14:14:02 aero-server romm[1845525]:         body_params=get_flat_body_params(route.dependant),
août 03 14:14:02 aero-server romm[1845525]:         name=route.unique_id,
août 03 14:14:02 aero-server romm[1845525]:         embed_body_fields=route._embed_body_fields,
août 03 14:14:02 aero-server romm[1845525]:     )
août 03 14:14:02 aero-server romm[1845525]: TypeError: get_body_field() got an unexpected keyword argument 'body_params'
août 03 14:14:02 aero-server romm[1845525]: get_body_field() got an unexpected keyword argument 'body_params'
août 03 14:14:02 aero-server romm[1845525]: INFO:          [RomM][glogging][2026-08-03 14:14:02] Worker exiting (pid: 1845525)
août 03 14:14:03 aero-server romm[1845516]: [2026-08-03 14:14:03 +0200] [1845516] [ERROR] Worker (pid:1845522) exited with code 3.
août 03 14:14:03 aero-server romm[1845516]: [2026-08-03 14:14:03 +0200] [1845516] [INFO] Worker (pid:1845525) was sent SIGTERM!
août 03 14:14:03 aero-server romm[1845516]: [2026-08-03 14:14:03 +0200] [1845516] [ERROR] Shutting down: Master
août 03 14:14:03 aero-server romm[1845516]: [2026-08-03 14:14:03 +0200] [1845516] [ERROR] Reason: Worker failed to boot.
août 03 14:14:03 aero-server systemd[1]: romm.service: Main process exited, code=exited, status=3/NOTIMPLEMENTED
```
Reverting commit [python3Packages.fastapi-pagination: 0.15.15 -> 0.15.16 (#547153)](42cd904020cc5e6bd579da13452700db81e18102 ) got it working again.
