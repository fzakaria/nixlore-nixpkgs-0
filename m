From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Tue, 17 Mar 2026 22:31:23 +0000
Message-ID: <494583.c4078382097@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4078382097
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It appears there may be an issue with the dashboard actually, pretty sure that worked before this upgrade. It seems to be an issue with `python3` binary missing somehow? Everything else I'm using seems to work fine though
>
>
> Error logs
>
> ```
> 2026-03-17T12:43:14.207+0000 7f3b9837f6c0  0 [balancer INFO root] prepared 0/10 upmap changes
> 2026-03-17T12:43:14.289+0000 7f3b6c9ff6c0  0 [dashboard WARNING ceph.cryptotools.remote] CryptoCaller will run: ['python3', '-m', 'ceph.cryptotools.cryptotools', 'password_hash']
> 2026-03-17T12:43:14.291+0000 7f3b6c9ff6c0  0 [dashboard ERROR exception] Internal Server Error
> Traceback (most recent call last):
>   File "/nix/store/mlkhqarqngpdhni62rq7z7jmx8gambbl-ceph-20.2.0-lib/lib/ceph/mgr/dashboard/services/exception.py", line 47, in dashboard_exception_handler
>     return handler(*args, **kwargs)
>            ^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/n4pjacfw8dwb10flc4szxl0pp9ksj599-python3-3.12.12-env/lib/python3.12/site-packages/cherrypy/_cpdispatch.py", line 54, in __call__
>     return self.callable(*self.args, **self.kwargs)
>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/mlkhqarqngpdhni62rq7z7jmx8gambbl-ceph-20.2.0-lib/lib/ceph/mgr/dashboard/controllers/_base_controller.py", line 264, in inner
>     ret = func(*args, **kwargs)
>           ^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/mlkhqarqngpdhni62rq7z7jmx8gambbl-ceph-20.2.0-lib/lib/ceph/mgr/dashboard/controllers/_rest_controller.py", line 193, in wrapper
>     return func(*vpath, **params)
>            ^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/mlkhqarqngpdhni62rq7z7jmx8gambbl-ceph-20.2.0-lib/lib/ceph/mgr/dashboard/controllers/auth.py", line 61, in create
>     user_data = AuthManager.authenticate(username, password)
>                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/mlkhqarqngpdhni62rq7z7jmx8gambbl-ceph-20.2.0-lib/lib/ceph/mgr/dashboard/services/auth/auth.py", line 301, in authenticate
>     return cls.AUTH_PROVIDER.authenticate(username, password)  # type: ignore
>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/mlkhqarqngpdhni62rq7z7jmx8gambbl-ceph-20.2.0-lib/lib/ceph/mgr/dashboard/services/access_control.py", line 975, in authenticate
>     if user.enabled and user.compare_password(password) \
>                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/mlkhqarqngpdhni62rq7z7jmx8gambbl-ceph-20.2.0-lib/lib/ceph/mgr/dashboard/services/access_control.py", line 388, in compare_password
>     pass_hash = password_hash(password, salt_password=self.password)
>                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/mlkhqarqngpdhni62rq7z7jmx8gambbl-ceph-20.2.0-lib/lib/ceph/mgr/mgr_util.py", line 930, in password_hash
>     return cc.password_hash(password, salt_password)
>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/87sp70d6k4671mfv15kgvn8nq19adiyy-ceph-20.2.0/lib/python3.12/site-packages/ceph/cryptotools/remote.py", line 158, in password_hash
>     result = self._run(
>              ^^^^^^^^^^
>   File "/nix/store/87sp70d6k4671mfv15kgvn8nq19adiyy-ceph-20.2.0/lib/python3.12/site-packages/ceph/cryptotools/remote.py", line 68, in _run
>     return subprocess.run(
>            ^^^^^^^^^^^^^^^
>   File "/nix/store/flbw79qdmvzbdrafd93avy5a7d29m2vb-python3-3.12.12/lib/python3.12/subprocess.py", line 548, in run
>     with Popen(*popenargs, **kwargs) as process:
>          ^^^^^^^^^^^^^^^^^^^^^^^^^^^
>   File "/nix/store/flbw79qdmvzbdrafd93avy5a7d29m2vb-python3-3.12.12/lib/python3.12/subprocess.py", line 1026, in __init__
>     self._execute_child(args, executable, preexec_fn, close_fds,
>   File "/nix/store/flbw79qdmvzbdrafd93avy5a7d29m2vb-python3-3.12.12/lib/python3.12/subprocess.py", line 1955, in _execute_child
>     raise child_exception_type(errno_num, err_msg, err_filename)
> FileNotFoundError: [Errno 2] No such file or directory: 'python3'
> 2026-03-17T12:43:14.291+0000 7f3b6c9ff6c0  0 [dashboard ERROR request] [::ffff:100.64.0.3:33390] [POST] [500] [0.003s] [513.0B] [b020199d-38f4-4b0c-94ec-3461442fd602] /api/auth
> 2026-03-17T12:43:14.291+0000 7f3b6c9ff6c0  0 [dashboard ERROR request] [b'{"status": "500 Internal Server Error", "detail": "The server encountered an unexpected condition which prevented it from fulfilling the request.", "request_id": "b020199d-38f4-4b0c-94ec-3461442fd602"}
> ```
>
>

Looking at the error, I note 2 things:

1. It's understandable that the error is only happening on Tentacle, because in the Ceph PyO3 workaround they are creating another process to run cryptographic operations.
2. The fix is likely just wrapping the binary for the dashboard (and maybe other components as well) to include the custom python env in the PATH
