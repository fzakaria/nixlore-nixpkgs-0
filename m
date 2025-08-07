From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.opower: refactor
Date: Thu, 07 Aug 2025 09:23:38 +0000
Message-ID: <431702.c3163275343@nixpkgs.nixlore.dev>
In-Reply-To: <431702@nixpkgs.nixlore.dev>
References: <431702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431702#issuecomment-3163275343
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 431702`
Commit: `f2909b4ec5aa957c9b9edb468a132ad03624d6f1`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.opower

  :white_check_mark: 4 packages built:

- python312Packages.opower
- python312Packages.opower.dist
- python313Packages.opower
- python313Packages.opower.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.opower
<pre>                           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/homeassistant/components/opower/config_flow.py", line 138, in async_step_reauth
    return await self.async_step_reauth_confirm()
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/homeassistant/components/opower/config_flow.py", line 156, in async_step_reauth_confirm
    if select_utility(reauth_entry.data[CONF_UTILITY]).accepts_mfa():
       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: type object 'ConEd' has no attribute 'accepts_mfa'
=========================== short test summary info ============================
FAILED tests/components/opower/test_config_flow.py::test_form - AttributeError: type object 'PGE' has no attribute 'accepts_mfa'
FAILED tests/components/opower/test_config_flow.py::test_form_with_mfa - AttributeError: type object 'ConEd' has no attribute 'accepts_mfa'
FAILED tests/components/opower/test_config_flow.py::test_form_with_mfa_bad_secret - AttributeError: type object 'ConEd' has no attribute 'accepts_mfa'
FAILED tests/components/opower/test_config_flow.py::test_form_exceptions[api_exception0-invalid_auth] - AttributeError: type object 'PGE' has no attribute 'accepts_mfa'
FAILED tests/components/opower/test_config_flow.py::test_form_exceptions[api_exception1-cannot_connect] - AttributeError: type object 'PGE' has no attribute 'accepts_mfa'
FAILED tests/components/opower/test_config_flow.py::test_form_not_already_configured - AttributeError: type object 'PGE' has no attribute 'accepts_mfa'
FAILED tests/components/opower/test_config_flow.py::test_form_valid_reauth - assert 0 == 1
FAILED tests/components/opower/test_config_flow.py::test_form_valid_reauth_with_mfa - assert 0 == 1
ERROR tests/components/opower/test_config_flow.py::test_form_valid_reauth - AttributeError: type object 'PGE' has no attribute 'accepts_mfa'
ERROR tests/components/opower/test_config_flow.py::test_form_valid_reauth_with_mfa - AttributeError: type object 'ConEd' has no attribute 'accepts_mfa'
==================== 8 failed, 1 passed, 2 errors in 0.94s =====================</pre>
