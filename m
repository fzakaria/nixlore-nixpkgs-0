From: "ThwyIgo" <ThwyIgo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ulfius: fix dependencies propagation.
Date: Thu, 08 Jan 2026 17:59:49 +0000
Message-ID: <478129.c3725024149@nixpkgs.nixlore.dev>
In-Reply-To: <478129@nixpkgs.nixlore.dev>
References: <478129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478129#issuecomment-3725024149
X-GitHub-Login: ThwyIgo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we also remove the duplicated dependencies from `meshtasticd` ?

`meshtasticd` currently fails to build on my PC. I haven't done any modification to it's derivation.

Logs from `nix build .#meshtasticd`:
```
error: Cannot build '/nix/store/chjr49vq6xqzq8k3yw6903bc7298z27g-meshtasticd-2.7.16.a597230.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/i7g05a5fb8qmpqrvbmn89hjcc0cggr6z-meshtasticd-2.7.16.a597230
       Last 25 log lines:
       >     )
       >     ^
       >   File "/nix/store/gcg60v3c5n1wh9cg80hm7nzkyhnpaldr-python3.13-requests-2.32.5/lib/python3.13/site-packages/requests/sessions.py", line 589, in request
       >     resp = self.send(prep, **send_kwargs)
       >   File "/nix/store/gcg60v3c5n1wh9cg80hm7nzkyhnpaldr-python3.13-requests-2.32.5/lib/python3.13/site-packages/requests/sessions.py", line 703, in send
       >     r = adapter.send(request, **kwargs)
       >   File "/nix/store/gcg60v3c5n1wh9cg80hm7nzkyhnpaldr-python3.13-requests-2.32.5/lib/python3.13/site-packages/requests/adapters.py", line 677, in send
       >     raise ConnectionError(e, request=request)
       > requests.exceptions.ConnectionError: HTTPSConnectionPool(host='github.com', port=443): Max retries exceeded with url: /meshtastic/ArduinoThread/archive/b841b0415721f1341ea41cccfb4adccfaf951567.zip (Caused by NameResolutionError("HTTPSConnection(host='github.com', port=443): Failed to resolve 'github.com' ([Errno -3] Temporary failure in name resolution)"))
       >
       > ============================================================
       >
       > An unexpected error occurred. Further steps:
       >
       > * Verify that you have the latest version of PlatformIO using
       >   `python -m pip install -U platformio` command
       >
       > * Try to find answer in FAQ Troubleshooting section
       >   https://docs.platformio.org/page/faq/index.html
       >
       > * Report this problem to the developers
       >   https://github.com/platformio/platformio-core/issues
       >
       > ============================================================
       >
       For full logs, run:
         nix log /nix/store/chjr49vq6xqzq8k3yw6903bc7298z27g-meshtasticd-2.7.16.a597230.drv
```

My computer pings github.com just fine, have you got any ideas on why is this happening?
