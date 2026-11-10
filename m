From: "mirdukkkkk" <mirdukkkkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: 3.5.0 -> 3.5.2
Date: Tue, 10 Nov 2026 11:35:57 +0000
Message-ID: <583133.c6766278582@nixpkgs.nixlore.dev>
In-Reply-To: <583133@nixpkgs.nixlore.dev>
References: <583133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583133#issuecomment-6766278582
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's a persistent test regressed on aarch64-darwin, at least [on 26.05](https://hydra.nixos.org/build/352837292) and I can reproduce it as well:
>
> ```
> 
> ----- output-control-chars log follows
> 
> Traceback (most recent call last):
> 
>   File "/nix/var/nix/builds/nix-4151-201594254/rsync-3.5.2/testsuite/output-control-chars_test.py", line 16, in <module>
> 
>     LOCALES = available_locales()
> 
>   File "/nix/var/nix/builds/nix-4151-201594254/rsync-3.5.2/testsuite/output-control-chars_test.py", line 9, in available_locales
> 
>     proc = subprocess.run(['locale', '-a'], stdout=subprocess.PIPE,
> 
>                           stderr=subprocess.DEVNULL)
> 
>   File "/nix/store/9g7kfh3f8n1vvycdlw15j46zsfmjqvv7-python3-3.13.18/lib/python3.13/subprocess.py", line 555, in run
> 
>     with Popen(*popenargs, **kwargs) as process:
> 
>          ~~~~~^^^^^^^^^^^^^^^^^^^^^^
> 
>   File "/nix/store/9g7kfh3f8n1vvycdlw15j46zsfmjqvv7-python3-3.13.18/lib/python3.13/subprocess.py", line 1040, in __init__
> 
>     self._execute_child(args, executable, preexec_fn, close_fds,
> 
>     ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> 
>                         pass_fds, cwd, env,
> 
>                         ^^^^^^^^^^^^^^^^^^^
> 
>     ...<5 lines>...
> 
>                         gid, gids, uid, umask,
> 
>                         ^^^^^^^^^^^^^^^^^^^^^^
> 
>                         start_new_session, process_group)
> 
>                         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> 
>   File "/nix/store/9g7kfh3f8n1vvycdlw15j46zsfmjqvv7-python3-3.13.18/lib/python3.13/subprocess.py", line 1992, in _execute_child
> 
>     raise child_exception_type(errno_num, err_msg, err_filename)
> 
> FileNotFoundError: [Errno 2] No such file or directory: 'locale'
> 
> ----- output-control-chars log ends
> 
> FAIL    output-control-chars
> 
> ```
I looked into what was going on. Today I'll create a patch for the test that's failing. I'll also open a PR in upstream, since this issue is primarily an upstream problem.
