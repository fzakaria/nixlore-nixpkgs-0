From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datalad-gooey: apply upstream PR to fix build
Date: Sun, 28 Sep 2025 15:51:41 +0000
Message-ID: <442570.c3343810823@nixpkgs.nixlore.dev>
In-Reply-To: <442570@nixpkgs.nixlore.dev>
References: <442570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442570#issuecomment-3343810823
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You mean system keyring? Doesn't seem to be a good practice to test like that.

Agreed. I don't think there is a way to disable the test behavior, as it is not a test but in the app itself. We could skip the tests altogether for darwin? Not sure its a good idea, though.
Log:
```
datalad-gooey> /nix/store/3qgqalhgxnl0sv17adfk8zdr9w2jqw90-python3.13-keyring-25.6.0/lib/python3.13/site-packages/keyring/backends/macOS/__init__.py:61: in get_password
datalad-gooey>     return api.find_generic_password(self.keychain, service, username)
datalad-gooey>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
datalad-gooey> /nix/store/3qgqalhgxnl0sv17adfk8zdr9w2jqw90-python3.13-keyring-25.6.0/lib/python3.13/site-packages/keyring/backends/macOS/api.py:156: in find_generic_password
datalad-gooey>     Error.raise_for_status(status)
datalad-gooey> /nix/store/3qgqalhgxnl0sv17adfk8zdr9w2jqw90-python3.13-keyring-25.6.0/lib/python3.13/site-packages/keyring/backends/macOS/api.py:126: in raise_for_status
datalad-gooey>     raise cls(status, "Unknown Error")
datalad-gooey> E   keyring.backends.macOS.api.Error: (-50, 'Unknown Error')
datalad-gooey>
datalad-gooey> The above exception was the direct cause of the following exception:
datalad-gooey> /nix/store/i8r431v9g2hwh9g0kkp2lrgd426szgnq-python3-3.13.7/lib/python3.13/importlib/__init__.py:88: in import_module
datalad-gooey>     return _bootstrap._gcd_import(name[level:], package, level)
datalad-gooey>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
datalad-gooey> <frozen importlib._bootstrap>:1387: in _gcd_import
datalad-gooey>     ???
datalad-gooey> <frozen importlib._bootstrap>:1360: in _find_and_load
datalad-gooey>     ???
datalad-gooey> <frozen importlib._bootstrap>:1331: in _find_and_load_unlocked
datalad-gooey>     ???
datalad-gooey> <frozen importlib._bootstrap>:935: in _load_unlocked
datalad-gooey>     ???
datalad-gooey> /nix/store/wi545s8n8fr6wylzs5r5asa168s1ndqq-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/assertion/rewrite.py:186: in exec_module
datalad-gooey>     exec(co, module.__dict__)
datalad-gooey> datalad_gooey/conftest.py:7: in <module>
datalad-gooey>     from .app import GooeyApp
datalad-gooey> datalad_gooey/app.py:52: in <module>
datalad-gooey>     from .dataladcmd_ui import GooeyDataladCmdUI
datalad-gooey> datalad_gooey/dataladcmd_ui.py:21: in <module>
datalad-gooey>     from .param_form_utils import populate_form_w_params
datalad-gooey> datalad_gooey/param_form_utils.py:158: in <module>
datalad-gooey>     'credential': EnsureCredentialName(allow_none=True, allow_new=True),
datalad-gooey>                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
datalad-gooey> datalad_gooey/constraints.py:522: in __init__
datalad-gooey>     super().__init__(*self._get_choices_())
datalad-gooey> datalad_gooey/constraints.py:550: in _get_choices_
datalad-gooey>     for i in credman.query():
datalad-gooey>              ^^^^^^^^^^^^^^^
datalad-gooey> /nix/store/3ds04jcnnmsfic5fvlpsjvpq6bim7jvi-python3.13-datalad-next-1.6.0-unstable-2025-07-04/lib/python3.13/site-packages/datalad_next/credman/manager.py:577: in query
datalad-gooey>     return list(matches)
datalad-gooey>            ^^^^^^^^^^^^^
datalad-gooey> /nix/store/3ds04jcnnmsfic5fvlpsjvpq6bim7jvi-python3.13-datalad-next-1.6.0-unstable-2025-07-04/lib/python3.13/site-packages/datalad_next/credman/manager.py:521: in query_
datalad-gooey>     cred = self.get(name, _prompt=None, _type_hint=legacy_type_hint)
datalad-gooey>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
datalad-gooey> /nix/store/3ds04jcnnmsfic5fvlpsjvpq6bim7jvi-python3.13-datalad-next-1.6.0-unstable-2025-07-04/lib/python3.13/site-packages/datalad_next/credman/manager.py:174: in get
datalad-gooey>     cred = self._get_legacy_credential_from_keyring(
datalad-gooey> /nix/store/3ds04jcnnmsfic5fvlpsjvpq6bim7jvi-python3.13-datalad-next-1.6.0-unstable-2025-07-04/lib/python3.13/site-packages/datalad_next/credman/manager.py:909: in _get_legacy_credential_from_keyring
datalad-gooey>     val = self._keyring.get(name, field)
datalad-gooey>           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
datalad-gooey> /nix/store/mh18sv7m7d3xf85bdi1wlyq3jr3pikyc-python3.13-datalad-1.2.1/lib/python3.13/site-packages/datalad/support/keyring_.py:81: in get
datalad-gooey>     return self._keyring.get_password(self._get_service_name(name), field)
datalad-gooey>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
datalad-gooey> /nix/store/3qgqalhgxnl0sv17adfk8zdr9w2jqw90-python3.13-keyring-25.6.0/lib/python3.13/site-packages/keyring/core.py:63: in get_password
datalad-gooey>     return get_keyring().get_password(service_name, username)
datalad-gooey>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
datalad-gooey> /nix/store/3qgqalhgxnl0sv17adfk8zdr9w2jqw90-python3.13-keyring-25.6.0/lib/python3.13/site-packages/keyring/backends/chainer.py:49: in get_password
datalad-gooey>     password = keyring.get_password(service, username)
datalad-gooey>                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
datalad-gooey> /nix/store/3qgqalhgxnl0sv17adfk8zdr9w2jqw90-python3.13-keyring-25.6.0/lib/python3.13/site-packages/keyring/backends/macOS/__init__.py:21: in wrapper
datalad-gooey>     return func(self, *args, **kwargs)
datalad-gooey>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^
datalad-gooey> /nix/store/3qgqalhgxnl0sv17adfk8zdr9w2jqw90-python3.13-keyring-25.6.0/lib/python3.13/site-packages/keyring/backends/macOS/__init__.py:67: in get_password
datalad-gooey>     raise KeyringError(f"Can't get password from keychain: {e}") from e
datalad-gooey> E   keyring.errors.KeyringError: Can't get password from keychain: (-50, 'Unknown Error')
datalad-gooey> =========================== short test summary info ============================
datalad-gooey> ERROR datalad_gooey - keyring.errors.KeyringError: Can't get password from keychain: (-50, 'Unkno...
datalad-gooey> !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
datalad-gooey> =============================== 1 error in 0.72s ===============================
```
