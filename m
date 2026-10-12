From: "psmedianator" <psmedianator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcec: split outputs
Date: Mon, 12 Oct 2026 11:08:36 +0000
Message-ID: <570484.c6123054848@nixpkgs.nixlore.dev>
In-Reply-To: <570484@nixpkgs.nixlore.dev>
References: <570484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570484#issuecomment-6123054848
X-GitHub-Login: psmedianator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @ungeskriptet, this change did broke the `pycec` package and that results in broken Home Assistant `hdmi_cec` integration.

```python
ModuleNotFoundError: No module named 'cec'
    import cec
  File "/nix/store/j6dqxpzf2wpdg7z7c87w76mbcsb23dn4-python3.14-pycec-0.6.0/lib/python3.14/site-packages/pycec/cec.py", line 20, in __init__
    )
        name=display_name[:12], activate_source=False, device_type=device_type
    adapter = CecAdapter(
  File "/nix/store/pmw2bffgd6yj3h6g5azm61pdn4qdh0ga-homeassistant-2026.9.4/lib/python3.14/site-packages/homeassistant/components/hdmi_cec/__init__.py", line 221, in setup
    return fn(*args, **kwargs)
  File "/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/lib/python3.14/concurrent/futures/thread.py", line 73, in run
    result = ctx.run(self.task)
  File "/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/lib/python3.14/concurrent/futures/thread.py", line 86, in run
             ^^^^^^^^^^
    result = await task
  File "/nix/store/pmw2bffgd6yj3h6g5azm61pdn4qdh0ga-homeassistant-2026.9.4/lib/python3.14/site-packages/homeassistant/setup.py", line 425, in _async_setup_component
Traceback (most recent call last):
ERROR (MainThread) [homeassistant.setup] Error during setup of component hdmi_cec: No module named 'cec'
```
