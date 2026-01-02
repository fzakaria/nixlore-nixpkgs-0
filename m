From: "MICHAELABICK" <MICHAELABICK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: frigate: python module grpc missing when genai is used
Date: Fri, 02 Jan 2026 23:08:37 +0000
Message-ID: <476410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476410
X-GitHub-Login: MICHAELABICK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Enabling and configuring the Frigate `genai` feature results in a `ModuleNotFound` error for `grpc` and genai descriptions are not created.

### Steps to reproduce

Enable and configure the genai feature in Frigate. Here is an example reproducer config using the Frigate NixOS module (even though I believe this issue is with the Frigate package itself, and not the NixOS module) that should result in the same issue:
```
services.frigate.settings.genai = {
  enabled = true;
  provider = "gemini";
  api_key = "{FRIGATE_GEMINI_API_KEY}";
  model = "gemini-2.0-flash";
};
```
### Expected behaviour

genai descriptions should be created by frigate and no `ModuleNotFound` errors should appear in logs.

### Screenshots

_No response_

### Relevant log output
```console
Jan 02 08:41:12 frigate frigate[730]: Process embeddings_manager:
Jan 02 08:41:12 frigate frigate[730]: Traceback (most recent call last):
Jan 02 08:41:12 frigate frigate[730]:   File "/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13/multiproce>
Jan 02 08:41:12 frigate frigate[730]:     self.run()
Jan 02 08:41:12 frigate frigate[730]:     ~~~~~~~~^^
Jan 02 08:41:12 frigate frigate[730]:   File "/nix/store/xp3k71kdzj2n4hq81gl6j57rvm1yhy52-frigate-0.16.3/lib/python3.13/site-packag>
Jan 02 08:41:12 frigate frigate[730]:     return run(*args, **kwargs)
Jan 02 08:41:12 frigate frigate[730]:   File "/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13/multiproce>
Jan 02 08:41:12 frigate frigate[730]:     self._target(*self._args, **self._kwargs)
Jan 02 08:41:12 frigate frigate[730]:     ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jan 02 08:41:12 frigate frigate[730]:   File "/nix/store/xp3k71kdzj2n4hq81gl6j57rvm1yhy52-frigate-0.16.3/lib/python3.13/site-packag>
Jan 02 08:41:12 frigate frigate[730]:     maintainer = EmbeddingMaintainer(
Jan 02 08:41:12 frigate frigate[730]:         db,
Jan 02 08:41:12 frigate frigate[730]:     ...<2 lines>...
Jan 02 08:41:12 frigate frigate[730]:         stop_event,
Jan 02 08:41:12 frigate frigate[730]:     )
Jan 02 08:41:12 frigate frigate[730]:   File "/nix/store/xp3k71kdzj2n4hq81gl6j57rvm1yhy52-frigate-0.16.3/lib/python3.13/site-packag>
Jan 02 08:41:12 frigate frigate[730]:     self.genai_client = get_genai_client(config)
Jan 02 08:41:12 frigate frigate[730]:                         ~~~~~~~~~~~~~~~~^^^^^^^^
Jan 02 08:41:12 frigate frigate[730]:   File "/nix/store/xp3k71kdzj2n4hq81gl6j57rvm1yhy52-frigate-0.16.3/lib/python3.13/site-packag>
Jan 02 08:41:12 frigate frigate[730]:     load_providers()
Jan 02 08:41:12 frigate frigate[730]:     ~~~~~~~~~~~~~~^^
Jan 02 08:41:12 frigate frigate[730]:   File "/nix/store/xp3k71kdzj2n4hq81gl6j57rvm1yhy52-frigate-0.16.3/lib/python3.13/site-packag>
Jan 02 08:41:12 frigate frigate[486]: [2026-01-02 08:41:12] frigate.app                    INFO    : Capture process not started fo>
Jan 02 08:41:12 frigate frigate[486]: [2026-01-02 08:41:12] frigate.app                    INFO    : Capture process started for fr>
Jan 02 08:41:12 frigate frigate[486]: [2026-01-02 08:41:12] frigate.app                    INFO    : Capture process not started fo>
Jan 02 08:41:12 frigate frigate[486]: [2026-01-02 08:41:12] frigate.app                    INFO    : Capture process not started fo>
Jan 02 08:41:12 frigate frigate[486]: [2026-01-02 08:41:12] frigate.app                    INFO    : Capture process started for la>
Jan 02 08:41:12 frigate frigate[486]: [2026-01-02 08:41:12] frigate.app                    INFO    : Capture process started for li>
Jan 02 08:41:12 frigate frigate[730]: Process embeddings_manager:
Jan 02 08:41:12 frigate frigate[730]: Traceback (most recent call last):
Jan 02 08:41:12 frigate frigate[730]:   File "/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13/multiproce>
Jan 02 08:41:12 frigate frigate[730]:     self.run()
Jan 02 08:41:12 frigate frigate[730]:     ~~~~~~~~^^
Jan 02 08:41:12 frigate frigate[730]:   File "/nix/store/xp3k71kdzj2n4hq81gl6j57rvm1yhy52-frigate-0.16.3/lib/python3.13/site-packag>
Jan 02 08:41:12 frigate frigate[730]:     return run(*args, **kwargs)
Jan 02 08:41:12 frigate frigate[730]:   File "/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13/multiproce>
Jan 02 08:41:12 frigate frigate[730]:     self._target(*self._args, **self._kwargs)
Jan 02 08:41:12 frigate frigate[730]:     ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jan 02 08:41:12 frigate frigate[730]:   File "/nix/store/xp3k71kdzj2n4hq81gl6j57rvm1yhy52-frigate-0.16.3/lib/python3.13/site-packag>
Jan 02 08:41:12 frigate frigate[730]:     maintainer = EmbeddingMaintainer(
Jan 02 08:41:12 frigate frigate[730]:         db,
Jan 02 08:41:12 frigate frigate[730]:     ...<2 lines>...
Jan 02 08:41:12 frigate frigate[730]:         stop_event,
Jan 02 08:41:12 frigate frigate[730]:     )
Jan 02 08:41:12 frigate frigate[730]:   File "/nix/store/xp3k71kdzj2n4hq81gl6j57rvm1yhy52-frigate-0.16.3/lib/python3.13/site-packag>
Jan 02 08:41:12 frigate frigate[730]:     self.genai_client = get_genai_client(config)
Jan 02 08:41:12 frigate frigate[730]:                         ~~~~~~~~~~~~~~~~^^^^^^^^
Jan 02 08:41:12 frigate frigate[730]:   File "/nix/store/xp3k71kdzj2n4hq81gl6j57rvm1yhy52-frigate-0.16.3/lib/python3.13/site-packag>
Jan 02 08:41:12 frigate frigate[730]:     load_providers()
Jan 02 08:41:12 frigate frigate[730]:     ~~~~~~~~~~~~~~^^
Jan 02 08:41:12 frigate frigate[730]:   File "/nix/store/xp3k71kdzj2n4hq81gl6j57rvm1yhy52-frigate-0.16.3/lib/python3.13/site-packag>
Jan 02 08:41:12 frigate frigate[730]:     importlib.import_module(module_name)
Jan 02 08:41:12 frigate frigate[730]:     ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^
Jan 02 08:41:12 frigate frigate[730]:   File "/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13/importlib/>
Jan 02 08:41:12 frigate frigate[730]:     return _bootstrap._gcd_import(name[level:], package, level)
Jan 02 08:41:12 frigate frigate[730]:            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jan 02 08:41:12 frigate frigate[730]:   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
Jan 02 08:41:12 frigate frigate[730]:   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
Jan 02 08:41:12 frigate frigate[730]:   File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
Jan 02 08:41:12 frigate frigate[730]:   File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
Jan 02 08:41:12 frigate frigate[730]:   File "<frozen importlib._bootstrap_external>", line 1023, in exec_module
Jan 02 08:41:12 frigate frigate[730]:   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
Jan 02 08:41:12 frigate frigate[730]:   File "/nix/store/xp3k71kdzj2n4hq81gl6j57rvm1yhy52-frigate-0.16.3/lib/python3.13/site-packag>
Jan 02 08:41:12 frigate frigate[730]:     import google.generativeai as genai
Jan 02 08:41:12 frigate frigate[730]:   File "/nix/store/q97sqvh1hixvlk22h9i6v6qp579f1mpc-python3.13-google-generativeai-0.8.5/lib/>
Jan 02 08:41:12 frigate frigate[730]:     from google.generativeai import caching
Jan 02 08:41:12 frigate frigate[730]:   File "/nix/store/q97sqvh1hixvlk22h9i6v6qp579f1mpc-python3.13-google-generativeai-0.8.5/lib/>
Jan 02 08:41:12 frigate frigate[730]:     from google.generativeai import protos
Jan 02 08:41:12 frigate frigate[730]:   File "/nix/store/q97sqvh1hixvlk22h9i6v6qp579f1mpc-python3.13-google-generativeai-0.8.5/lib/>
Jan 02 08:41:12 frigate frigate[730]:     from google.ai.generativelanguage_v1beta.types import *
Jan 02 08:41:12 frigate frigate[730]:   File "/nix/store/hcd5a4z24s9abz9p10nlmr5f22jir89k-python3.13-google-ai-generativelanguage-0>
Jan 02 08:41:12 frigate frigate[730]:     from .services.cache_service import CacheServiceAsyncClient, CacheServiceClient
Jan 02 08:41:12 frigate frigate[730]:   File "/nix/store/hcd5a4z24s9abz9p10nlmr5f22jir89k-python3.13-google-ai-generativelanguage-0>
Jan 02 08:41:12 frigate frigate[730]:     from .async_client import CacheServiceAsyncClient
Jan 02 08:41:12 frigate frigate[730]:   File "/nix/store/hcd5a4z24s9abz9p10nlmr5f22jir89k-python3.13-google-ai-generativelanguage-0>
Jan 02 08:41:12 frigate frigate[730]:     from google.api_core import gapic_v1
Jan 02 08:41:12 frigate frigate[730]:   File "/nix/store/gg5ph64zhvv6ss4mnk0733ixzam5wwlp-python3.13-google-api-core-2.26.0/lib/pyt>
Jan 02 08:41:12 frigate frigate[730]:     from google.api_core.gapic_v1 import config
Jan 02 08:41:12 frigate frigate[730]:   File "/nix/store/gg5ph64zhvv6ss4mnk0733ixzam5wwlp-python3.13-google-api-core-2.26.0/lib/pyt>
Jan 02 08:41:12 frigate frigate[730]:     import grpc
Jan 02 08:41:12 frigate frigate[730]: ModuleNotFoundError: No module named 'grpc'
```
### Additional context

It appears that the `grpc` module is a transitive, optional dependency of `google-api-core` (which itself is a dependency of `google-generativeai`).

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.12-11-pve, NixOS, 25.11 (Xantusia), 25.11.20251226.f560cce`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/4skf2pc138s9ki0ajdpll0ad2nqcg8s0-source`

### Notify maintainers

@mweinelt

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
GitHub: https://github.com/NixOS/nixpkgs/issues/476410
