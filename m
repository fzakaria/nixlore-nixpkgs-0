From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdudaemon: init at 1.1.1
Date: Fri, 27 Mar 2026 17:27:36 +0000
Message-ID: <499230.r4022620547@nixpkgs.nixlore.dev>
In-Reply-To: <499230@nixpkgs.nixlore.dev>
References: <499230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499230#pullrequestreview-4022620547
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll leave the NixOS module to someone else, but a few more things regarding the Python package:

- Besides being used as an application, is pdudaemon also typically used as a library?
  - No → Please move the package to `pkgs/by-name` and use [`buildPythonApplication`](https://nixos.org/manual/nixpkgs/unstable/#buildpythonapplication-function) instead of `buildPythonPackage`
  - Yes → Keep the module where it is right now, add an additional minimal application derivation in `pkgs/by-name` that just calls [`toPythonApplication`](https://nixos.org/manual/nixpkgs/unstable/#topythonapplication-function)
- It looks like pdudaemon has a clear main binary — `pdudaemon`. If that's correct, please add it as [`meta.mainProgram`](https://nixos.org/manual/nixpkgs/unstable/#var-meta-mainProgram).
- Consider [adding the NixOS test to `passthru.tests`](https://nixos.org/manual/nixpkgs/unstable/#var-passthru-tests-nixos) of the Python package
- The `pdudaemon`  binary seems to be broken for `python314Packages.pdudaemon` (see traceback below). That's not (yet) a problem if pdudaemon is only added as an application (i.e., in `pkgs/by-name`) because our current default Python version is 3.13. But if pdudaemon is also added as a library (i.e., there is a `python314Packages.pdudaemon`), I'd disable for Python ≥3.14 (`disable = pythonAtLeast "3.14"`).

  Traceback
<pre>
Traceback (most recent call last):
  File "/nix/store/la3sghy1y5342ahlspyw21amfyflnm6m-python3.14-pdudaemon-1.1.1/bin/.pdudaemon-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/la3sghy1y5342ahlspyw21amfyflnm6m-python3.14-pdudaemon-1.1.1/lib/python3.14/site-packages/pdudaemon/__init__.py", line 210, in main
    loop = asyncio.get_event_loop()
  File "/nix/store/8gnchv834z56s561v3sx2h0ra1a2xn46-python3-3.14.3/lib/python3.14/asyncio/events.py", line 715, in get_event_loop
    raise RuntimeError('There is no current event loop in thread %r.'
                       % threading.current_thread().name)
RuntimeError: There is no current event loop in thread 'MainThread'.
</pre>

In any case, it might be worth reporting the 3.14 breakage upstream. Reason for the breakage is documented in the [`asyncio.get_event_loop` docs](https://docs.python.org/3/library/asyncio-eventloop.html#asyncio.get_event_loop).
