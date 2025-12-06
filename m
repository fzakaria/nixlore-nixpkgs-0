From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] borgbackup: 1.4.2 -> 1.4.3
Date: Sat, 06 Dec 2025 21:26:32 +0000
Message-ID: <468535.c3621174607@nixpkgs.nixlore.dev>
In-Reply-To: <468535@nixpkgs.nixlore.dev>
References: <468535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468535#issuecomment-3621174607
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 468535`
Commit: `99d9866454d4cd96465ab630e2a25c93d1fe3372`

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- borgmatic
- borgmatic.dist
- prometheus-borgmatic-exporter
- prometheus-borgmatic-exporter.dist

  :white_check_mark: 8 packages built:

- borgbackup
- borgbackup.dist
- borgbackup.doc
- borgbackup.man
- emborg (python313Packages.emborg)
- emborg.dist (python313Packages.emborg.dist)
- python312Packages.emborg
- python312Packages.emborg.dist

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

Error logs: `x86_64-darwin`

borgmatic
<pre>self = &lt;[AttributeError(&quot;&#x27;WatchedFileHandler&#x27; object has no attribute &#x27;level&#x27;&quot;) raised in repr()] WatchedFileHandler object at 0x10f8d3750&gt;

    def _open(self):
        &quot;&quot;&quot;
        Open the current base file with the (original) mode and encoding.
        Return the resulting stream.
        &quot;&quot;&quot;
        open_func = self._builtin_open
&gt;       return open_func(self.baseFilename, self.mode,
                         encoding=self.encoding, errors=self.errors)
E       PermissionError: [Errno 13] Permission denied: &#x27;/tmp/logfile&#x27;

/nix/store/84s01mzl74vh69aphpl3rf07pp49pkz0-python3-3.13.9/lib/python3.13/logging/__init__.py:1248: PermissionError
=========================== short test summary info ============================
FAILED tests/integration/config/test_generate.py::test_write_configuration_with_already_existing_file_and_overwrite_does_not_raise - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/config.yaml&#x27;
FAILED tests/integration/config/test_validate.py::test_parse_configuration_raises_for_missing_config_file - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/config.yaml&#x27;
FAILED tests/unit/test_logger.py::test_configure_logging_to_log_file_instead_of_syslog - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/logfile&#x27;
FAILED tests/unit/test_logger.py::test_configure_logging_to_both_log_file_and_syslog - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/logfile&#x27;
FAILED tests/unit/test_logger.py::test_configure_logging_to_log_file_formats_with_custom_log_format - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/logfile&#x27;
================ 5 failed, 2467 passed, 1 deselected in 10.62s =================</pre>

---

Error logs: `aarch64-darwin`

prometheus-borgmatic-exporter
<pre>      )
    File &quot;/nix/store/hzizw5r6x6akxm4zw387vajbd3hdb112-python3.13-waitress-3.0.2/lib/python3.13/site-packages/waitress/server.py&quot;, line 243, in __init__
      self.bind_server_socket()
      ~~~~~~~~~~~~~~~~~~~~~~~^^
    File &quot;/nix/store/hzizw5r6x6akxm4zw387vajbd3hdb112-python3.13-waitress-3.0.2/lib/python3.13/site-packages/waitress/server.py&quot;, line 364, in bind_server_socket
      self.bind(sockaddr)
      ~~~~~~~~~^^^^^^^^^^
    File &quot;/nix/store/hzizw5r6x6akxm4zw387vajbd3hdb112-python3.13-waitress-3.0.2/lib/python3.13/site-packages/waitress/wasyncore.py&quot;, line 374, in bind
      return self.socket.bind(addr)
             ~~~~~~~~~~~~~~~~^^^^^^
  PermissionError: [Errno 1] Operation not permitted

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_http.py::test_metrics_endpoint - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
=================== 1 failed, 26 passed, 1 warning in 1.78s ====================</pre>
