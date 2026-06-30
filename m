From: "nemeott" <nemeott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.viztracer: init at 1.1.1
Date: Tue, 30 Jun 2026 19:02:57 +0000
Message-ID: <536140.c4847023528@nixpkgs.nixlore.dev>
In-Reply-To: <536140@nixpkgs.nixlore.dev>
References: <536140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536140#issuecomment-4847023528
X-GitHub-Login: nemeott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting some issues trying to use the packages built with `nixpkgs review pr 536140`. They build fine and the review says it's good, but running the packages results in errors.
```bash
(nix-shell:1) nathan@icarus:~/.cache/nixpkgs-review/pr-536140-5$ viztracer
Traceback (most recent call last):
  File "/nix/store/a0l1gfjdrvpc5rwkb46gn3cdkl5019q0-python3.13-viztracer-1.1.1/bin/.viztracer-wrapped", line 6, in <module>
    from viztracer.main import main
  File "/nix/store/1fhczdnfg44v9ld0r7q0q0fb09d7f6cj-python3.14-viztracer-1.1.1/lib/python3.14/site-packages/viztracer/__init__.py", line 8, in <module>
    from .decorator import ignore_function, log_sparse, trace_and_save
  File "/nix/store/1fhczdnfg44v9ld0r7q0q0fb09d7f6cj-python3.14-viztracer-1.1.1/lib/python3.14/site-packages/viztracer/decorator.py", line 10, in <module>
    from .viztracer import VizTracer, get_tracer
  File "/nix/store/1fhczdnfg44v9ld0r7q0q0fb09d7f6cj-python3.14-viztracer-1.1.1/lib/python3.14/site-packages/viztracer/viztracer.py", line 13, in <module>
    from viztracer.snaptrace import Tracer
ModuleNotFoundError: No module named 'viztracer.snaptrace'

(nix-shell:1) nathan@icarus:~/.cache/nixpkgs-review/pr-536140-5$ vizviewer
Traceback (most recent call last):
  File "/nix/store/a0l1gfjdrvpc5rwkb46gn3cdkl5019q0-python3.13-viztracer-1.1.1/bin/.vizviewer-wrapped", line 6, in <module>
    from viztracer.viewer import viewer_main
  File "/nix/store/1fhczdnfg44v9ld0r7q0q0fb09d7f6cj-python3.14-viztracer-1.1.1/lib/python3.14/site-packages/viztracer/__init__.py", line 8, in <module>
    from .decorator import ignore_function, log_sparse, trace_and_save
  File "/nix/store/1fhczdnfg44v9ld0r7q0q0fb09d7f6cj-python3.14-viztracer-1.1.1/lib/python3.14/site-packages/viztracer/decorator.py", line 10, in <module>
    from .viztracer import VizTracer, get_tracer
  File "/nix/store/1fhczdnfg44v9ld0r7q0q0fb09d7f6cj-python3.14-viztracer-1.1.1/lib/python3.14/site-packages/viztracer/viztracer.py", line 13, in <module>
    from viztracer.snaptrace import Tracer
ModuleNotFoundError: No module named 'viztracer.snaptrace'
```
What looks concerning to me is that there is a Python version mismatch: everything uses python 3.14 except for the first line, which uses 3.13. When I build on my system with `nix shell .#python313Packages.viztracer` and `nix shell .#python314Packages.viztracer` both the binaries run fine.
