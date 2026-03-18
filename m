From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant.python.pkgs.pytest-homeassistant-custom-component: 0.13.317 -> 0.13.318
Date: Wed, 18 Mar 2026 16:25:20 +0000
Message-ID: <501063.c4083862771@nixpkgs.nixlore.dev>
In-Reply-To: <501063@nixpkgs.nixlore.dev>
References: <501063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501063#issuecomment-4083862771
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501063`
Commit: `5932c2875f1abe7898b4a9dd67956a10c376d985`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- home-assistant-custom-components.frigate
- home-assistant-custom-components.thewatchman

  :white_check_mark: 17 packages built:

- home-assistant-custom-components.dreo
- home-assistant-custom-components.gtfs-realtime
- home-assistant-custom-components.hass_web_proxy
- home-assistant-custom-components.homematicip_local
- home-assistant-custom-components.midea_ac
- home-assistant-custom-components.mitsubishi
- home-assistant-custom-components.moonraker
- home-assistant-custom-components.mypyllant
- home-assistant-custom-components.octopus_energy
- home-assistant-custom-components.openplantbook
- home-assistant-custom-components.oref_alert
- home-assistant-custom-components.pirate-weather
- home-assistant-custom-components.plant
- home-assistant-custom-components.powercalc
- home-assistant-custom-components.sleep_as_android_mqtt
- python314Packages.homeassistant-stubs
- python314Packages.homeassistant-stubs.dist

---

Error logs: `x86_64-linux`

home-assistant-custom-components.frigate
<pre>INFO     homeassistant.loader:loader.py:784 Loaded file_upload from homeassistant.components.file_upload
INFO     homeassistant.loader:loader.py:784 Loaded http from homeassistant.components.http
INFO     homeassistant.setup:setup.py:393 Setting up http
WARNING  aiohttp_fast_zlib:__init__.py:55 zlib_ng and isal are not available, falling back to zlib, performance will be degraded.
INFO     homeassistant.setup:setup.py:393 Setting up file_upload
INFO     homeassistant.setup:setup.py:393 Setting up mqtt
=============================== warnings summary ===============================
tests/test_api.py::test_get_token_success
tests/test_api.py::test_refresh_token_if_needed_without_expires
tests/test_api.py::test_refresh_token_if_needed_with_expires
tests/test_api.py::test_get_auth_headers
tests/test_api.py::test_get_token_missing_exp_claim
  /nix/store/87d82wj0blikl4af80406n5qny3ij18g-python3.14-pyjwt-2.11.0/lib/python3.14/site-packages/jwt/api_jwt.py:153: InsecureKeyLengthWarning: The HMAC key is 6 bytes long, which is below the minimum recommended length of 32 bytes for SHA256. See RFC 7518 Section 3.2.
    return self._jws.encode(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_integration_services.py::test_review_summarize_service_version_check - AssertionError: Regex pattern did not match.
FAILED tests/test_integration_services.py::test_review_summarize_service_no_integration - AssertionError: Regex pattern did not match.
=========== 2 failed, 252 passed, 5 deselected, 5 warnings in 31.12s ===========</pre>

home-assistant-custom-components.thewatchman
<pre>        context = parser_client.get_automation_context(&#x27;light.living_room&#x27;)
        assert context is not None
        assert context[&quot;is_automation_context&quot;] is True
        assert context[&quot;parent_type&quot;] == &quot;automation&quot;
&gt;       assert context[&quot;parent_alias&quot;] == &quot;Morning Routine&quot;
E       AssertionError: assert &#x27;Template Service&#x27; == &#x27;Morning Routine&#x27;
E
E         - Morning Routine
E         + Template Service

tests/tests/test_parser_automations_scripts.py:43: AssertionError
----------------------------- Captured stderr call -----------------------------
INFO:custom_components.watchman:Migrating database from version 0 to 2
------------------------------ Captured log call -------------------------------
INFO     custom_components.watchman:parser_core.py:776 Migrating database from version 0 to 2
--------------------------- snapshot report summary ----------------------------
4 snapshots passed.
=========================== short test summary info ============================
FAILED tests/tests/test_parser_automations_scripts.py::test_automations_parsing - AssertionError: assert &#x27;Template Service&#x27; == &#x27;Morning Routine&#x27;
================= 1 failed, 68 passed, 1 deselected in 18.22s ==================</pre>
