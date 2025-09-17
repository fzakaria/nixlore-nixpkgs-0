From: "pcarrier" <pcarrier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: immich-machine-learning: needs a writeable home directory
Date: Wed, 17 Sep 2025 21:19:21 +0000
Message-ID: <443871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443871
X-GitHub-Login: pcarrier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Logs a lot of errors and does not work. AFAICT needs a home directory where it can write, unlike /var/empty.
```
pcarrier@rabbit ~> doas journalctl -u immich-machine-learning.service|curl --data-binary @- https://srv.us
https://srv.us/hcxorserjfvavadww5h6kj6keolnyetq
```
### Steps to reproduce

- Run a NixOS system with immich enabled as in https://github.com/pcarrier/sys/blob/main/feat/media.nix#L23-L27
- Set it up then upload a photo
- Check the logs as per `journalctl` above

### Expected behaviour

My photos get processed by local AI

### Screenshots

_No response_

### Relevant log output
```console
Sep 13 09:58:22 rabbit systemd[1]: Started immich machine learning.
Sep 13 09:58:22 rabbit machine-learning[664351]: [2025-09-13 09:58:22 +0000] [664351] [INFO] Starting gunicorn 23.0.0
Sep 13 09:58:22 rabbit machine-learning[664351]: [2025-09-13 09:58:22 +0000] [664351] [INFO] Listening at: http://127.0.0.1:3003 (664351)
Sep 13 09:58:22 rabbit machine-learning[664351]: [2025-09-13 09:58:22 +0000] [664351] [INFO] Using worker: immich_ml.config.CustomUvicornWorker
Sep 13 09:58:22 rabbit machine-learning[664417]: [2025-09-13 09:58:22 +0000] [664417] [INFO] Booting worker with pid: 664417
Sep 13 09:58:23 rabbit machine-learning[664417]: mkdir -p failed for path /var/empty/.config/matplotlib: [Errno 1] Operation not permitted: '/var/empty/.config'
Sep 13 09:58:23 rabbit machine-learning[664417]: Matplotlib created a temporary cache directory at /tmp/matplotlib-ck5xgsku because there was an issue with the default path (/var/empty/.config/matplotlib); it is highly recommended to set the MPLCONFIGDIR environment variable to a writable directory, in particular to speed up the import of Matplotlib and to better support multiprocessing.
Sep 13 09:58:24 rabbit machine-learning[664417]: [2025-09-13 09:58:24 +0000] [664417] [INFO] Started server process [664417]
Sep 13 09:58:24 rabbit machine-learning[664417]: [2025-09-13 09:58:24 +0000] [664417] [INFO] Waiting for application startup.
Sep 13 09:58:24 rabbit machine-learning[664417]: [2025-09-13 09:58:24 +0000] [664417] [INFO] Application startup complete.
Sep 13 11:33:16 rabbit machine-learning[664417]: [200B blob data]
Sep 13 11:33:16 rabbit machine-learning[664417]: [2025-09-13 11:33:16 +0000] [664417] [ERROR] Exception in ASGI application
Sep 13 11:33:16 rabbit machine-learning[664417]: Traceback (most recent call last):
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/w4rq6p638drsjk6fq0637dfmxxcaaqy7-python3.13-uvicorn-0.35.0/lib/python3.13/site-packages/uvicorn/protocols/http/httptools_impl.py", line 409, in run_asgi
Sep 13 11:33:16 rabbit machine-learning[664417]:     result = await app(  # type: ignore[func-returns-value]
Sep 13 11:33:16 rabbit machine-learning[664417]:              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 13 11:33:16 rabbit machine-learning[664417]:         self.scope, self.receive, self.send
Sep 13 11:33:16 rabbit machine-learning[664417]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 13 11:33:16 rabbit machine-learning[664417]:     )
Sep 13 11:33:16 rabbit machine-learning[664417]:     ^
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/w4rq6p638drsjk6fq0637dfmxxcaaqy7-python3.13-uvicorn-0.35.0/lib/python3.13/site-packages/uvicorn/middleware/proxy_headers.py", line 60, in __call__
Sep 13 11:33:16 rabbit machine-learning[664417]:     return await self.app(scope, receive, send)
Sep 13 11:33:16 rabbit machine-learning[664417]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/w0qr744zq6fi9pw54famn3wvjhr7h7mh-python3.13-fastapi-0.116.1/lib/python3.13/site-packages/fastapi/applications.py", line 1054, in __call__
Sep 13 11:33:16 rabbit machine-learning[664417]:     await super().__call__(scope, receive, send)
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/svji8gzvgriax1c4lbawbn17irmz66lg-python3.13-starlette-0.47.2/lib/python3.13/site-packages/starlette/applications.py", line 113, in __call__
Sep 13 11:33:16 rabbit machine-learning[664417]:     await self.middleware_stack(scope, receive, send)
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/svji8gzvgriax1c4lbawbn17irmz66lg-python3.13-starlette-0.47.2/lib/python3.13/site-packages/starlette/middleware/errors.py", line 186, in __call__
Sep 13 11:33:16 rabbit machine-learning[664417]:     raise exc
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/svji8gzvgriax1c4lbawbn17irmz66lg-python3.13-starlette-0.47.2/lib/python3.13/site-packages/starlette/middleware/errors.py", line 164, in __call__
Sep 13 11:33:16 rabbit machine-learning[664417]:     await self.app(scope, receive, _send)
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/svji8gzvgriax1c4lbawbn17irmz66lg-python3.13-starlette-0.47.2/lib/python3.13/site-packages/starlette/middleware/exceptions.py", line 63, in __call__
Sep 13 11:33:16 rabbit machine-learning[664417]:     await wrap_app_handling_exceptions(self.app, conn)(scope, receive, send)
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/svji8gzvgriax1c4lbawbn17irmz66lg-python3.13-starlette-0.47.2/lib/python3.13/site-packages/starlette/_exception_handler.py", line 53, in wrapped_app
Sep 13 11:33:16 rabbit machine-learning[664417]:     raise exc
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/svji8gzvgriax1c4lbawbn17irmz66lg-python3.13-starlette-0.47.2/lib/python3.13/site-packages/starlette/_exception_handler.py", line 42, in wrapped_app
Sep 13 11:33:16 rabbit machine-learning[664417]:     await app(scope, receive, sender)
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/svji8gzvgriax1c4lbawbn17irmz66lg-python3.13-starlette-0.47.2/lib/python3.13/site-packages/starlette/routing.py", line 716, in __call__
Sep 13 11:33:16 rabbit machine-learning[664417]:     await self.middleware_stack(scope, receive, send)
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/svji8gzvgriax1c4lbawbn17irmz66lg-python3.13-starlette-0.47.2/lib/python3.13/site-packages/starlette/routing.py", line 736, in app
Sep 13 11:33:16 rabbit machine-learning[664417]:     await route.handle(scope, receive, send)
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/svji8gzvgriax1c4lbawbn17irmz66lg-python3.13-starlette-0.47.2/lib/python3.13/site-packages/starlette/routing.py", line 290, in handle
Sep 13 11:33:16 rabbit machine-learning[664417]:     await self.app(scope, receive, send)
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/svji8gzvgriax1c4lbawbn17irmz66lg-python3.13-starlette-0.47.2/lib/python3.13/site-packages/starlette/routing.py", line 78, in app
Sep 13 11:33:16 rabbit machine-learning[664417]:     await wrap_app_handling_exceptions(app, request)(scope, receive, send)
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/svji8gzvgriax1c4lbawbn17irmz66lg-python3.13-starlette-0.47.2/lib/python3.13/site-packages/starlette/_exception_handler.py", line 53, in wrapped_app
Sep 13 11:33:16 rabbit machine-learning[664417]:     raise exc
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/svji8gzvgriax1c4lbawbn17irmz66lg-python3.13-starlette-0.47.2/lib/python3.13/site-packages/starlette/_exception_handler.py", line 42, in wrapped_app
Sep 13 11:33:16 rabbit machine-learning[664417]:     await app(scope, receive, sender)
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/svji8gzvgriax1c4lbawbn17irmz66lg-python3.13-starlette-0.47.2/lib/python3.13/site-packages/starlette/routing.py", line 75, in app
Sep 13 11:33:16 rabbit machine-learning[664417]:     response = await f(request)
Sep 13 11:33:16 rabbit machine-learning[664417]:                ^^^^^^^^^^^^^^^^
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/w0qr744zq6fi9pw54famn3wvjhr7h7mh-python3.13-fastapi-0.116.1/lib/python3.13/site-packages/fastapi/routing.py", line 302, in app
Sep 13 11:33:16 rabbit machine-learning[664417]:     raw_response = await run_endpoint_function(
Sep 13 11:33:16 rabbit machine-learning[664417]:                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 13 11:33:16 rabbit machine-learning[664417]:     ...<3 lines>...
Sep 13 11:33:16 rabbit machine-learning[664417]:     )
Sep 13 11:33:16 rabbit machine-learning[664417]:     ^
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/w0qr744zq6fi9pw54famn3wvjhr7h7mh-python3.13-fastapi-0.116.1/lib/python3.13/site-packages/fastapi/routing.py", line 213, in run_endpoint_function
Sep 13 11:33:16 rabbit machine-learning[664417]:     return await dependant.call(**values)
Sep 13 11:33:16 rabbit machine-learning[664417]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/l5i76ihjlh0zl5c1phqnlllbx1wjlxa8-immich-machine-learning-1.140.1/lib/python3.13/site-packages/immich_ml/main.py", line 177, in predict
Sep 13 11:33:16 rabbit machine-learning[664417]:     response = await run_inference(inputs, entries)
Sep 13 11:33:16 rabbit machine-learning[664417]:                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/l5i76ihjlh0zl5c1phqnlllbx1wjlxa8-immich-machine-learning-1.140.1/lib/python3.13/site-packages/immich_ml/main.py", line 200, in run_inference
Sep 13 11:33:16 rabbit machine-learning[664417]:     await asyncio.gather(*[_run_inference(entry) for entry in without_deps])
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/l5i76ihjlh0zl5c1phqnlllbx1wjlxa8-immich-machine-learning-1.140.1/lib/python3.13/site-packages/immich_ml/main.py", line 194, in _run_inference
Sep 13 11:33:16 rabbit machine-learning[664417]:     model = await load(model)
Sep 13 11:33:16 rabbit machine-learning[664417]:             ^^^^^^^^^^^^^^^^^
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/l5i76ihjlh0zl5c1phqnlllbx1wjlxa8-immich-machine-learning-1.140.1/lib/python3.13/site-packages/immich_ml/main.py", line 238, in load
Sep 13 11:33:16 rabbit machine-learning[664417]:     return await run(_load, model)
Sep 13 11:33:16 rabbit machine-learning[664417]:            ^^^^^^^^^^^^^^^^^^^^^^^
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/l5i76ihjlh0zl5c1phqnlllbx1wjlxa8-immich-machine-learning-1.140.1/lib/python3.13/site-packages/immich_ml/main.py", line 213, in run
Sep 13 11:33:16 rabbit machine-learning[664417]:     return await asyncio.get_running_loop().run_in_executor(thread_pool, partial_func)
Sep 13 11:33:16 rabbit machine-learning[664417]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/concurrent/futures/thread.py", line 59, in run
Sep 13 11:33:16 rabbit machine-learning[664417]:     result = self.fn(*self.args, **self.kwargs)
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/l5i76ihjlh0zl5c1phqnlllbx1wjlxa8-immich-machine-learning-1.140.1/lib/python3.13/site-packages/immich_ml/main.py", line 225, in _load
Sep 13 11:33:16 rabbit machine-learning[664417]:     model.load()
Sep 13 11:33:16 rabbit machine-learning[664417]:     ~~~~~~~~~~^^
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/l5i76ihjlh0zl5c1phqnlllbx1wjlxa8-immich-machine-learning-1.140.1/lib/python3.13/site-packages/immich_ml/models/base.py", line 51, in load
Sep 13 11:33:16 rabbit machine-learning[664417]:     self.download()
Sep 13 11:33:16 rabbit machine-learning[664417]:     ~~~~~~~~~~~~~^^
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/l5i76ihjlh0zl5c1phqnlllbx1wjlxa8-immich-machine-learning-1.140.1/lib/python3.13/site-packages/immich_ml/models/base.py", line 44, in download
Sep 13 11:33:16 rabbit machine-learning[664417]:     self._download()
Sep 13 11:33:16 rabbit machine-learning[664417]:     ~~~~~~~~~~~~~~^^
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/l5i76ihjlh0zl5c1phqnlllbx1wjlxa8-immich-machine-learning-1.140.1/lib/python3.13/site-packages/immich_ml/models/base.py", line 76, in _download
Sep 13 11:33:16 rabbit machine-learning[664417]:     snapshot_download(
Sep 13 11:33:16 rabbit machine-learning[664417]:     ~~~~~~~~~~~~~~~~~^
Sep 13 11:33:16 rabbit machine-learning[664417]:         f"immich-app/{clean_name(self.model_name)}",
Sep 13 11:33:16 rabbit machine-learning[664417]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 13 11:33:16 rabbit machine-learning[664417]:     ...<2 lines>...
Sep 13 11:33:16 rabbit machine-learning[664417]:         ignore_patterns=ignored_patterns.get(self.model_format, []),
Sep 13 11:33:16 rabbit machine-learning[664417]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 13 11:33:16 rabbit machine-learning[664417]:     )
Sep 13 11:33:16 rabbit machine-learning[664417]:     ^
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/r95sd1jhd4227c4qji6211rysx70r5df-python3.13-huggingface-hub-0.34.4/lib/python3.13/site-packages/huggingface_hub/utils/_validators.py", line 114, in _inner_fn
Sep 13 11:33:16 rabbit machine-learning[664417]:     return fn(*args, **kwargs)
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/r95sd1jhd4227c4qji6211rysx70r5df-python3.13-huggingface-hub-0.34.4/lib/python3.13/site-packages/huggingface_hub/_snapshot_download.py", line 332, in snapshot_download
Sep 13 11:33:16 rabbit machine-learning[664417]:     thread_map(
Sep 13 11:33:16 rabbit machine-learning[664417]:     ~~~~~~~~~~^
Sep 13 11:33:16 rabbit machine-learning[664417]:         _inner_hf_hub_download,
Sep 13 11:33:16 rabbit machine-learning[664417]:         ^^^^^^^^^^^^^^^^^^^^^^^
Sep 13 11:33:16 rabbit machine-learning[664417]:     ...<4 lines>...
Sep 13 11:33:16 rabbit machine-learning[664417]:         tqdm_class=tqdm_class or hf_tqdm,
Sep 13 11:33:16 rabbit machine-learning[664417]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 13 11:33:16 rabbit machine-learning[664417]:     )
Sep 13 11:33:16 rabbit machine-learning[664417]:     ^
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/6adbhbqx86arizm6rcxzk2ds50ymdr7a-python3.13-tqdm-4.67.1/lib/python3.13/site-packages/tqdm/contrib/concurrent.py", line 69, in thread_map
Sep 13 11:33:16 rabbit machine-learning[664417]:     return _executor_map(ThreadPoolExecutor, fn, *iterables, **tqdm_kwargs)
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/6adbhbqx86arizm6rcxzk2ds50ymdr7a-python3.13-tqdm-4.67.1/lib/python3.13/site-packages/tqdm/contrib/concurrent.py", line 51, in _executor_map
Sep 13 11:33:16 rabbit machine-learning[664417]:     return list(tqdm_class(ex.map(fn, *iterables, chunksize=chunksize), **kwargs))
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/6adbhbqx86arizm6rcxzk2ds50ymdr7a-python3.13-tqdm-4.67.1/lib/python3.13/site-packages/tqdm/std.py", line 1181, in __iter__
Sep 13 11:33:16 rabbit machine-learning[664417]:     for obj in iterable:
Sep 13 11:33:16 rabbit machine-learning[664417]:                ^^^^^^^^
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/concurrent/futures/_base.py", line 619, in result_iterator
Sep 13 11:33:16 rabbit machine-learning[664417]:     yield _result_or_cancel(fs.pop())
Sep 13 11:33:16 rabbit machine-learning[664417]:           ~~~~~~~~~~~~~~~~~^^^^^^^^^^
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/concurrent/futures/_base.py", line 317, in _result_or_cancel
Sep 13 11:33:16 rabbit machine-learning[664417]:     return fut.result(timeout)
Sep 13 11:33:16 rabbit machine-learning[664417]:            ~~~~~~~~~~^^^^^^^^^
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/concurrent/futures/_base.py", line 456, in result
Sep 13 11:33:16 rabbit machine-learning[664417]:     return self.__get_result()
Sep 13 11:33:16 rabbit machine-learning[664417]:            ~~~~~~~~~~~~~~~~~^^
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/concurrent/futures/_base.py", line 401, in __get_result
Sep 13 11:33:16 rabbit machine-learning[664417]:     raise self._exception
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/concurrent/futures/thread.py", line 59, in run
Sep 13 11:33:16 rabbit machine-learning[664417]:     result = self.fn(*self.args, **self.kwargs)
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/r95sd1jhd4227c4qji6211rysx70r5df-python3.13-huggingface-hub-0.34.4/lib/python3.13/site-packages/huggingface_hub/_snapshot_download.py", line 306, in _inner_hf_hub_download
Sep 13 11:33:16 rabbit machine-learning[664417]:     return hf_hub_download(
Sep 13 11:33:16 rabbit machine-learning[664417]:         repo_id,
Sep 13 11:33:16 rabbit machine-learning[664417]:     ...<15 lines>...
Sep 13 11:33:16 rabbit machine-learning[664417]:         headers=headers,
Sep 13 11:33:16 rabbit machine-learning[664417]:     )
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/r95sd1jhd4227c4qji6211rysx70r5df-python3.13-huggingface-hub-0.34.4/lib/python3.13/site-packages/huggingface_hub/utils/_validators.py", line 114, in _inner_fn
Sep 13 11:33:16 rabbit machine-learning[664417]:     return fn(*args, **kwargs)
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/r95sd1jhd4227c4qji6211rysx70r5df-python3.13-huggingface-hub-0.34.4/lib/python3.13/site-packages/huggingface_hub/file_download.py", line 990, in hf_hub_download
Sep 13 11:33:16 rabbit machine-learning[664417]:     return _hf_hub_download_to_local_dir(
Sep 13 11:33:16 rabbit machine-learning[664417]:         # Destination
Sep 13 11:33:16 rabbit machine-learning[664417]:     ...<15 lines>...
Sep 13 11:33:16 rabbit machine-learning[664417]:         local_files_only=local_files_only,
Sep 13 11:33:16 rabbit machine-learning[664417]:     )
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/r95sd1jhd4227c4qji6211rysx70r5df-python3.13-huggingface-hub-0.34.4/lib/python3.13/site-packages/huggingface_hub/file_download.py", line 1300, in _hf_hub_download_to_local_dir
Sep 13 11:33:16 rabbit machine-learning[664417]:     _download_to_tmp_and_move(
Sep 13 11:33:16 rabbit machine-learning[664417]:     ~~~~~~~~~~~~~~~~~~~~~~~~~^
Sep 13 11:33:16 rabbit machine-learning[664417]:         incomplete_path=paths.incomplete_path(etag),
Sep 13 11:33:16 rabbit machine-learning[664417]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 13 11:33:16 rabbit machine-learning[664417]:     ...<8 lines>...
Sep 13 11:33:16 rabbit machine-learning[664417]:         xet_file_data=xet_file_data,
Sep 13 11:33:16 rabbit machine-learning[664417]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 13 11:33:16 rabbit machine-learning[664417]:     )
Sep 13 11:33:16 rabbit machine-learning[664417]:     ^
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/r95sd1jhd4227c4qji6211rysx70r5df-python3.13-huggingface-hub-0.34.4/lib/python3.13/site-packages/huggingface_hub/file_download.py", line 1723, in _download_to_tmp_and_move
Sep 13 11:33:16 rabbit machine-learning[664417]:     xet_get(
Sep 13 11:33:16 rabbit machine-learning[664417]:     ~~~~~~~^
Sep 13 11:33:16 rabbit machine-learning[664417]:         incomplete_path=incomplete_path,
Sep 13 11:33:16 rabbit machine-learning[664417]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 13 11:33:16 rabbit machine-learning[664417]:     ...<3 lines>...
Sep 13 11:33:16 rabbit machine-learning[664417]:         displayed_filename=filename,
Sep 13 11:33:16 rabbit machine-learning[664417]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 13 11:33:16 rabbit machine-learning[664417]:     )
Sep 13 11:33:16 rabbit machine-learning[664417]:     ^
Sep 13 11:33:16 rabbit machine-learning[664417]:   File "/nix/store/r95sd1jhd4227c4qji6211rysx70r5df-python3.13-huggingface-hub-0.34.4/lib/python3.13/site-packages/huggingface_hub/file_download.py", line 629, in xet_get
Sep 13 11:33:16 rabbit machine-learning[664417]:     download_files(
Sep 13 11:33:16 rabbit machine-learning[664417]:     ~~~~~~~~~~~~~~^
Sep 13 11:33:16 rabbit machine-learning[664417]:         xet_download_info,
Sep 13 11:33:16 rabbit machine-learning[664417]:         ^^^^^^^^^^^^^^^^^^
Sep 13 11:33:16 rabbit machine-learning[664417]:     ...<3 lines>...
Sep 13 11:33:16 rabbit machine-learning[664417]:         progress_updater=[progress_updater],
Sep 13 11:33:16 rabbit machine-learning[664417]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 13 11:33:16 rabbit machine-learning[664417]:     )
Sep 13 11:33:16 rabbit machine-learning[664417]:     ^
Sep 13 11:33:16 rabbit machine-learning[664417]: RuntimeError: Data processing error: I/O error: Operation not permitted (os error 1)
Sep 13 11:33:17 rabbit machine-learning[664417]: [200B blob data]
Sep 13 11:33:17 rabbit machine-learning[664417]: [2025-09-13 11:33:17 +0000] [664417] [ERROR] Exception in ASGI application
Sep 13 11:33:17 rabbit machine-learning[664417]: Traceback (most recent call last):
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/w4rq6p638drsjk6fq0637dfmxxcaaqy7-python3.13-uvicorn-0.35.0/lib/python3.13/site-packages/uvicorn/protocols/http/httptools_impl.py", line 409, in run_asgi
Sep 13 11:33:17 rabbit machine-learning[664417]:     result = await app(  # type: ignore[func-returns-value]
Sep 13 11:33:17 rabbit machine-learning[664417]:              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 13 11:33:17 rabbit machine-learning[664417]:         self.scope, self.receive, self.send
Sep 13 11:33:17 rabbit machine-learning[664417]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 13 11:33:17 rabbit machine-learning[664417]:     )
Sep 13 11:33:17 rabbit machine-learning[664417]:     ^
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/w4rq6p638drsjk6fq0637dfmxxcaaqy7-python3.13-uvicorn-0.35.0/lib/python3.13/site-packages/uvicorn/middleware/proxy_headers.py", line 60, in __call__
Sep 13 11:33:17 rabbit machine-learning[664417]:     return await self.app(scope, receive, send)
Sep 13 11:33:17 rabbit machine-learning[664417]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/w0qr744zq6fi9pw54famn3wvjhr7h7mh-python3.13-fastapi-0.116.1/lib/python3.13/site-packages/fastapi/applications.py", line 1054, in __call__
Sep 13 11:33:17 rabbit machine-learning[664417]:     await super().__call__(scope, receive, send)
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/svji8gzvgriax1c4lbawbn17irmz66lg-python3.13-starlette-0.47.2/lib/python3.13/site-packages/starlette/applications.py", line 113, in __call__
Sep 13 11:33:17 rabbit machine-learning[664417]:     await self.middleware_stack(scope, receive, send)
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/svji8gzvgriax1c4lbawbn17irmz66lg-python3.13-starlette-0.47.2/lib/python3.13/site-packages/starlette/middleware/errors.py", line 186, in __call__
Sep 13 11:33:17 rabbit machine-learning[664417]:     raise exc
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/svji8gzvgriax1c4lbawbn17irmz66lg-python3.13-starlette-0.47.2/lib/python3.13/site-packages/starlette/middleware/errors.py", line 164, in __call__
Sep 13 11:33:17 rabbit machine-learning[664417]:     await self.app(scope, receive, _send)
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/svji8gzvgriax1c4lbawbn17irmz66lg-python3.13-starlette-0.47.2/lib/python3.13/site-packages/starlette/middleware/exceptions.py", line 63, in __call__
Sep 13 11:33:17 rabbit machine-learning[664417]:     await wrap_app_handling_exceptions(self.app, conn)(scope, receive, send)
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/svji8gzvgriax1c4lbawbn17irmz66lg-python3.13-starlette-0.47.2/lib/python3.13/site-packages/starlette/_exception_handler.py", line 53, in wrapped_app
Sep 13 11:33:17 rabbit machine-learning[664417]:     raise exc
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/svji8gzvgriax1c4lbawbn17irmz66lg-python3.13-starlette-0.47.2/lib/python3.13/site-packages/starlette/_exception_handler.py", line 42, in wrapped_app
Sep 13 11:33:17 rabbit machine-learning[664417]:     await app(scope, receive, sender)
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/svji8gzvgriax1c4lbawbn17irmz66lg-python3.13-starlette-0.47.2/lib/python3.13/site-packages/starlette/routing.py", line 716, in __call__
Sep 13 11:33:17 rabbit machine-learning[664417]:     await self.middleware_stack(scope, receive, send)
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/svji8gzvgriax1c4lbawbn17irmz66lg-python3.13-starlette-0.47.2/lib/python3.13/site-packages/starlette/routing.py", line 736, in app
Sep 13 11:33:17 rabbit machine-learning[664417]:     await route.handle(scope, receive, send)
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/svji8gzvgriax1c4lbawbn17irmz66lg-python3.13-starlette-0.47.2/lib/python3.13/site-packages/starlette/routing.py", line 290, in handle
Sep 13 11:33:17 rabbit machine-learning[664417]:     await self.app(scope, receive, send)
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/svji8gzvgriax1c4lbawbn17irmz66lg-python3.13-starlette-0.47.2/lib/python3.13/site-packages/starlette/routing.py", line 78, in app
Sep 13 11:33:17 rabbit machine-learning[664417]:     await wrap_app_handling_exceptions(app, request)(scope, receive, send)
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/svji8gzvgriax1c4lbawbn17irmz66lg-python3.13-starlette-0.47.2/lib/python3.13/site-packages/starlette/_exception_handler.py", line 53, in wrapped_app
Sep 13 11:33:17 rabbit machine-learning[664417]:     raise exc
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/svji8gzvgriax1c4lbawbn17irmz66lg-python3.13-starlette-0.47.2/lib/python3.13/site-packages/starlette/_exception_handler.py", line 42, in wrapped_app
Sep 13 11:33:17 rabbit machine-learning[664417]:     await app(scope, receive, sender)
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/svji8gzvgriax1c4lbawbn17irmz66lg-python3.13-starlette-0.47.2/lib/python3.13/site-packages/starlette/routing.py", line 75, in app
Sep 13 11:33:17 rabbit machine-learning[664417]:     response = await f(request)
Sep 13 11:33:17 rabbit machine-learning[664417]:                ^^^^^^^^^^^^^^^^
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/w0qr744zq6fi9pw54famn3wvjhr7h7mh-python3.13-fastapi-0.116.1/lib/python3.13/site-packages/fastapi/routing.py", line 302, in app
Sep 13 11:33:17 rabbit machine-learning[664417]:     raw_response = await run_endpoint_function(
Sep 13 11:33:17 rabbit machine-learning[664417]:                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 13 11:33:17 rabbit machine-learning[664417]:     ...<3 lines>...
Sep 13 11:33:17 rabbit machine-learning[664417]:     )
Sep 13 11:33:17 rabbit machine-learning[664417]:     ^
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/w0qr744zq6fi9pw54famn3wvjhr7h7mh-python3.13-fastapi-0.116.1/lib/python3.13/site-packages/fastapi/routing.py", line 213, in run_endpoint_function
Sep 13 11:33:17 rabbit machine-learning[664417]:     return await dependant.call(**values)
Sep 13 11:33:17 rabbit machine-learning[664417]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/l5i76ihjlh0zl5c1phqnlllbx1wjlxa8-immich-machine-learning-1.140.1/lib/python3.13/site-packages/immich_ml/main.py", line 177, in predict
Sep 13 11:33:17 rabbit machine-learning[664417]:     response = await run_inference(inputs, entries)
Sep 13 11:33:17 rabbit machine-learning[664417]:                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/l5i76ihjlh0zl5c1phqnlllbx1wjlxa8-immich-machine-learning-1.140.1/lib/python3.13/site-packages/immich_ml/main.py", line 200, in run_inference
Sep 13 11:33:17 rabbit machine-learning[664417]:     await asyncio.gather(*[_run_inference(entry) for entry in without_deps])
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/l5i76ihjlh0zl5c1phqnlllbx1wjlxa8-immich-machine-learning-1.140.1/lib/python3.13/site-packages/immich_ml/main.py", line 194, in _run_inference
Sep 13 11:33:17 rabbit machine-learning[664417]:     model = await load(model)
Sep 13 11:33:17 rabbit machine-learning[664417]:             ^^^^^^^^^^^^^^^^^
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/l5i76ihjlh0zl5c1phqnlllbx1wjlxa8-immich-machine-learning-1.140.1/lib/python3.13/site-packages/immich_ml/main.py", line 238, in load
Sep 13 11:33:17 rabbit machine-learning[664417]:     return await run(_load, model)
Sep 13 11:33:17 rabbit machine-learning[664417]:            ^^^^^^^^^^^^^^^^^^^^^^^
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/l5i76ihjlh0zl5c1phqnlllbx1wjlxa8-immich-machine-learning-1.140.1/lib/python3.13/site-packages/immich_ml/main.py", line 213, in run
Sep 13 11:33:17 rabbit machine-learning[664417]:     return await asyncio.get_running_loop().run_in_executor(thread_pool, partial_func)
Sep 13 11:33:17 rabbit machine-learning[664417]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/concurrent/futures/thread.py", line 59, in run
Sep 13 11:33:17 rabbit machine-learning[664417]:     result = self.fn(*self.args, **self.kwargs)
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/l5i76ihjlh0zl5c1phqnlllbx1wjlxa8-immich-machine-learning-1.140.1/lib/python3.13/site-packages/immich_ml/main.py", line 225, in _load
Sep 13 11:33:17 rabbit machine-learning[664417]:     model.load()
Sep 13 11:33:17 rabbit machine-learning[664417]:     ~~~~~~~~~~^^
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/l5i76ihjlh0zl5c1phqnlllbx1wjlxa8-immich-machine-learning-1.140.1/lib/python3.13/site-packages/immich_ml/models/base.py", line 51, in load
Sep 13 11:33:17 rabbit machine-learning[664417]:     self.download()
Sep 13 11:33:17 rabbit machine-learning[664417]:     ~~~~~~~~~~~~~^^
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/l5i76ihjlh0zl5c1phqnlllbx1wjlxa8-immich-machine-learning-1.140.1/lib/python3.13/site-packages/immich_ml/models/base.py", line 44, in download
Sep 13 11:33:17 rabbit machine-learning[664417]:     self._download()
Sep 13 11:33:17 rabbit machine-learning[664417]:     ~~~~~~~~~~~~~~^^
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/l5i76ihjlh0zl5c1phqnlllbx1wjlxa8-immich-machine-learning-1.140.1/lib/python3.13/site-packages/immich_ml/models/base.py", line 76, in _download
Sep 13 11:33:17 rabbit machine-learning[664417]:     snapshot_download(
Sep 13 11:33:17 rabbit machine-learning[664417]:     ~~~~~~~~~~~~~~~~~^
Sep 13 11:33:17 rabbit machine-learning[664417]:         f"immich-app/{clean_name(self.model_name)}",
Sep 13 11:33:17 rabbit machine-learning[664417]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 13 11:33:17 rabbit machine-learning[664417]:     ...<2 lines>...
Sep 13 11:33:17 rabbit machine-learning[664417]:         ignore_patterns=ignored_patterns.get(self.model_format, []),
Sep 13 11:33:17 rabbit machine-learning[664417]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 13 11:33:17 rabbit machine-learning[664417]:     )
Sep 13 11:33:17 rabbit machine-learning[664417]:     ^
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/r95sd1jhd4227c4qji6211rysx70r5df-python3.13-huggingface-hub-0.34.4/lib/python3.13/site-packages/huggingface_hub/utils/_validators.py", line 114, in _inner_fn
Sep 13 11:33:17 rabbit machine-learning[664417]:     return fn(*args, **kwargs)
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/r95sd1jhd4227c4qji6211rysx70r5df-python3.13-huggingface-hub-0.34.4/lib/python3.13/site-packages/huggingface_hub/_snapshot_download.py", line 332, in snapshot_download
Sep 13 11:33:17 rabbit machine-learning[664417]:     thread_map(
Sep 13 11:33:17 rabbit machine-learning[664417]:     ~~~~~~~~~~^
Sep 13 11:33:17 rabbit machine-learning[664417]:         _inner_hf_hub_download,
Sep 13 11:33:17 rabbit machine-learning[664417]:         ^^^^^^^^^^^^^^^^^^^^^^^
Sep 13 11:33:17 rabbit machine-learning[664417]:     ...<4 lines>...
Sep 13 11:33:17 rabbit machine-learning[664417]:         tqdm_class=tqdm_class or hf_tqdm,
Sep 13 11:33:17 rabbit machine-learning[664417]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 13 11:33:17 rabbit machine-learning[664417]:     )
Sep 13 11:33:17 rabbit machine-learning[664417]:     ^
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/6adbhbqx86arizm6rcxzk2ds50ymdr7a-python3.13-tqdm-4.67.1/lib/python3.13/site-packages/tqdm/contrib/concurrent.py", line 69, in thread_map
Sep 13 11:33:17 rabbit machine-learning[664417]:     return _executor_map(ThreadPoolExecutor, fn, *iterables, **tqdm_kwargs)
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/6adbhbqx86arizm6rcxzk2ds50ymdr7a-python3.13-tqdm-4.67.1/lib/python3.13/site-packages/tqdm/contrib/concurrent.py", line 51, in _executor_map
Sep 13 11:33:17 rabbit machine-learning[664417]:     return list(tqdm_class(ex.map(fn, *iterables, chunksize=chunksize), **kwargs))
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/6adbhbqx86arizm6rcxzk2ds50ymdr7a-python3.13-tqdm-4.67.1/lib/python3.13/site-packages/tqdm/std.py", line 1181, in __iter__
Sep 13 11:33:17 rabbit machine-learning[664417]:     for obj in iterable:
Sep 13 11:33:17 rabbit machine-learning[664417]:                ^^^^^^^^
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/concurrent/futures/_base.py", line 619, in result_iterator
Sep 13 11:33:17 rabbit machine-learning[664417]:     yield _result_or_cancel(fs.pop())
Sep 13 11:33:17 rabbit machine-learning[664417]:           ~~~~~~~~~~~~~~~~~^^^^^^^^^^
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/concurrent/futures/_base.py", line 317, in _result_or_cancel
Sep 13 11:33:17 rabbit machine-learning[664417]:     return fut.result(timeout)
Sep 13 11:33:17 rabbit machine-learning[664417]:            ~~~~~~~~~~^^^^^^^^^
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/concurrent/futures/_base.py", line 456, in result
Sep 13 11:33:17 rabbit machine-learning[664417]:     return self.__get_result()
Sep 13 11:33:17 rabbit machine-learning[664417]:            ~~~~~~~~~~~~~~~~~^^
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/concurrent/futures/_base.py", line 401, in __get_result
Sep 13 11:33:17 rabbit machine-learning[664417]:     raise self._exception
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/concurrent/futures/thread.py", line 59, in run
Sep 13 11:33:17 rabbit machine-learning[664417]:     result = self.fn(*self.args, **self.kwargs)
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/r95sd1jhd4227c4qji6211rysx70r5df-python3.13-huggingface-hub-0.34.4/lib/python3.13/site-packages/huggingface_hub/_snapshot_download.py", line 306, in _inner_hf_hub_download
Sep 13 11:33:17 rabbit machine-learning[664417]:     return hf_hub_download(
Sep 13 11:33:17 rabbit machine-learning[664417]:         repo_id,
Sep 13 11:33:17 rabbit machine-learning[664417]:     ...<15 lines>...
Sep 13 11:33:17 rabbit machine-learning[664417]:         headers=headers,
Sep 13 11:33:17 rabbit machine-learning[664417]:     )
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/r95sd1jhd4227c4qji6211rysx70r5df-python3.13-huggingface-hub-0.34.4/lib/python3.13/site-packages/huggingface_hub/utils/_validators.py", line 114, in _inner_fn
Sep 13 11:33:17 rabbit machine-learning[664417]:     return fn(*args, **kwargs)
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/r95sd1jhd4227c4qji6211rysx70r5df-python3.13-huggingface-hub-0.34.4/lib/python3.13/site-packages/huggingface_hub/file_download.py", line 990, in hf_hub_download
Sep 13 11:33:17 rabbit machine-learning[664417]:     return _hf_hub_download_to_local_dir(
Sep 13 11:33:17 rabbit machine-learning[664417]:         # Destination
Sep 13 11:33:17 rabbit machine-learning[664417]:     ...<15 lines>...
Sep 13 11:33:17 rabbit machine-learning[664417]:         local_files_only=local_files_only,
Sep 13 11:33:17 rabbit machine-learning[664417]:     )
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/r95sd1jhd4227c4qji6211rysx70r5df-python3.13-huggingface-hub-0.34.4/lib/python3.13/site-packages/huggingface_hub/file_download.py", line 1300, in _hf_hub_download_to_local_dir
Sep 13 11:33:17 rabbit machine-learning[664417]:     _download_to_tmp_and_move(
Sep 13 11:33:17 rabbit machine-learning[664417]:     ~~~~~~~~~~~~~~~~~~~~~~~~~^
Sep 13 11:33:17 rabbit machine-learning[664417]:         incomplete_path=paths.incomplete_path(etag),
Sep 13 11:33:17 rabbit machine-learning[664417]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 13 11:33:17 rabbit machine-learning[664417]:     ...<8 lines>...
Sep 13 11:33:17 rabbit machine-learning[664417]:         xet_file_data=xet_file_data,
Sep 13 11:33:17 rabbit machine-learning[664417]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 13 11:33:17 rabbit machine-learning[664417]:     )
Sep 13 11:33:17 rabbit machine-learning[664417]:     ^
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/r95sd1jhd4227c4qji6211rysx70r5df-python3.13-huggingface-hub-0.34.4/lib/python3.13/site-packages/huggingface_hub/file_download.py", line 1723, in _download_to_tmp_and_move
Sep 13 11:33:17 rabbit machine-learning[664417]:     xet_get(
Sep 13 11:33:17 rabbit machine-learning[664417]:     ~~~~~~~^
Sep 13 11:33:17 rabbit machine-learning[664417]:         incomplete_path=incomplete_path,
Sep 13 11:33:17 rabbit machine-learning[664417]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 13 11:33:17 rabbit machine-learning[664417]:     ...<3 lines>...
Sep 13 11:33:17 rabbit machine-learning[664417]:         displayed_filename=filename,
Sep 13 11:33:17 rabbit machine-learning[664417]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 13 11:33:17 rabbit machine-learning[664417]:     )
Sep 13 11:33:17 rabbit machine-learning[664417]:     ^
Sep 13 11:33:17 rabbit machine-learning[664417]:   File "/nix/store/r95sd1jhd4227c4qji6211rysx70r5df-python3.13-huggingface-hub-0.34.4/lib/python3.13/site-packages/huggingface_hub/file_download.py", line 629, in xet_get
Sep 13 11:33:17 rabbit machine-learning[664417]:     download_files(
Sep 13 11:33:17 rabbit machine-learning[664417]:     ~~~~~~~~~~~~~~^
Sep 13 11:33:17 rabbit machine-learning[664417]:         xet_download_info,
Sep 13 11:33:17 rabbit machine-learning[664417]:         ^^^^^^^^^^^^^^^^^^
Sep 13 11:33:17 rabbit machine-learning[664417]:     ...<3 lines>...
Sep 13 11:33:17 rabbit machine-learning[664417]:         progress_updater=[progress_updater],
Sep 13 11:33:17 rabbit machine-learning[664417]:         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Sep 13 11:33:17 rabbit machine-learning[664417]:     )
Sep 13 11:33:17 rabbit machine-learning[664417]:     ^
Sep 13 11:33:17 rabbit machine-learning[664417]: RuntimeError: Data processing error: I/O error: Operation not permitted (os error 1)
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.44, NixOS, 25.11 (Xantusia), 25.11.20250916.08b8f92`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `""`
 - nixpkgs: `/nix/store/1xqlsrcmdw26ld0jicx7h5phds5c82mj-source`

### Notify maintainers

@dotlambda @jvanbruegge @Scrumplex @titaniumtown

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/443871
