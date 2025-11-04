From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: fix non-deterministic builds on darwin
Date: Tue, 04 Nov 2025 05:12:33 +0000
Message-ID: <458002.c3483897307@nixpkgs.nixlore.dev>
In-Reply-To: <458002@nixpkgs.nixlore.dev>
References: <458002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458002#issuecomment-3483897307
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 458002`
Commit: `3fdeea326a7e97e2faca770934d9ccf63f7ba626`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- prometheus-borgmatic-exporter
- prometheus-borgmatic-exporter.dist

  :white_check_mark: 10 packages built:

- borgbackup
- borgbackup.dist
- borgbackup.doc
- borgbackup.man
- borgmatic
- borgmatic.dist
- emborg (python313Packages.emborg)
- emborg.dist (python313Packages.emborg.dist)
- python312Packages.emborg
- python312Packages.emborg.dist

---

Error logs: `aarch64-darwin`

prometheus-borgmatic-exporter
<pre>      )
    File &quot;/nix/store/52qyfhdi98v2rgwliklqx91js1392ffm-python3.13-waitress-3.0.2/lib/python3.13/site-packages/waitress/server.py&quot;, line 243, in __init__
      self.bind_server_socket()
      ~~~~~~~~~~~~~~~~~~~~~~~^^
    File &quot;/nix/store/52qyfhdi98v2rgwliklqx91js1392ffm-python3.13-waitress-3.0.2/lib/python3.13/site-packages/waitress/server.py&quot;, line 364, in bind_server_socket
      self.bind(sockaddr)
      ~~~~~~~~~^^^^^^^^^^
    File &quot;/nix/store/52qyfhdi98v2rgwliklqx91js1392ffm-python3.13-waitress-3.0.2/lib/python3.13/site-packages/waitress/wasyncore.py&quot;, line 374, in bind
      return self.socket.bind(addr)
             ~~~~~~~~~~~~~~~~^^^^^^
  PermissionError: [Errno 1] Operation not permitted

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_http.py::test_metrics_endpoint - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
=================== 1 failed, 26 passed, 1 warning in 0.92s ====================</pre>
