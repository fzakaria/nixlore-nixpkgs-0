From: "supermarin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ib-async: init at 2.1.0, aeventkit: init at 2.1.0
Date: Thu, 27 Aug 2026 15:52:12 +0000
Message-ID: <554478.rc3873419253@nixpkgs.nixlore.dev>
In-Reply-To: <554478.rc3872033264@nixpkgs.nixlore.dev>
References: <554478@nixpkgs.nixlore.dev> <554478.rc3872033264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554478#discussion_r3873419253
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ib-async/default.nix b/pkgs/development/python-modules/ib-async/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  build-system = [ poetry-core ];
> +  dependencies = [
> +    aeventkit
> +    nest-asyncio
> +    tzdata_2025_3
> +  ];
> +

```
error: Cannot build '/nix/store/3ri3v76gcrkhnrjhlml6fxcfym48s7sz-python3.14-ib_async-2.1.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/4axk9x8shmram1i9wxry5k359g9kg159-python3.14-ib_async-2.1.0-dist
         /nix/store/4wn4jrz7d42c6r2xrq4hjc7zbqkphc4b-python3.14-ib_async-2.1.0
       Last 25 log lines:
       >
       > /nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/python3.14/asyncio/selector_events.py:683: ConnectionRefusedError
       > ------------------------------ Captured log call -------------------------------
       > ERROR    ib_async.client:client.py:232 API connection failed: ConnectionRefusedError(111, "Connect call failed ('127.0.0.1', 4001)")
       > ERROR    ib_async.client:client.py:235 Make sure API port on TWS/IBG is open
       > =============================== warnings summary ===============================
       > ../../nix/store/6aamjai1shjzq2bmg67pfkimd3l9cj76-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464
       >   /nix/store/6aamjai1shjzq2bmg67pfkimd3l9cj76-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py:1464: PytestConfigWarning: Unknown config option: asyncio_mode
       >
       >     self._warn_or_fail_if_strict(f"Unknown config option: {key}\n")
       >
       > tests/test_requests.py:5
       >   /build/source/tests/test_requests.py:5: PytestUnknownMarkWarning: Unknown pytest.mark.asyncio - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
       >     pytestmark = pytest.mark.asyncio
       >
       > tests/test_contract.py::test_contract_format_data_pd
       >   /build/source/ib_async/util.py:511: DeprecationWarning: 'asyncio.get_event_loop_policy' is deprecated and slated for removal in Python 3.16
       >     loop = asyncio.get_event_loop_policy().get_event_loop()
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_contract.py::test_contract_format_data_pd - ConnectionRefusedError: [Errno 111] Connect call failed ('127.0.0.1', 4001)
       > ERROR tests/test_requests.py::test_request_error_raised - Failed: '' requested an async fixture 'ib', with no plugin or hook that han...
       > ERROR tests/test_requests.py::test_account_summary - AssertionError
       > =================== 1 failed, 3 warnings, 2 errors in 0.31s ====================
       For full logs, run:
         nix log /nix/store/3ri3v76gcrkhnrjhlml6fxcfym48s7sz-python3.14-ib_async-2.1.0.drv
[
```
