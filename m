From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fittrackee: 0.11.2 -> 1.3.3
Date: Wed, 06 May 2026 20:13:53 +0000
Message-ID: <444673.c4391734958@nixpkgs.nixlore.dev>
In-Reply-To: <444673@nixpkgs.nixlore.dev>
References: <444673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444673#issuecomment-4391734958
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@traxys should I investigate those failures?

---
Edit:

These same 28 tests fail on `master` so they're unrelated to this PR.

canaille on master
```
==== 28 failed, 3717 passed, 85 skipped, 2402 warnings in 134.45s (0:02:14) ====
error: builder for '/nix/store/qzn17ayr7ah3miyxfnkawp21zna8vnvp-canaille-0.2.7.drv' failed with exit code 1;
       last 25 log lines:
       > FAILED tests/oidc/test_bad_flows.py::test_incomplete_requests[memory] - webtest.app.AppError: Bad response: 404 NOT FOUND (not 400)
       > FAILED tests/oidc/test_bad_flows.py::test_incomplete_requests[sql:postgresql] - webtest.app.AppError: Bad response: 404 NOT FOUND (not 400)
       > FAILED tests/oidc/test_bad_flows.py::test_incomplete_requests[sql:sqlite] - webtest.app.AppError: Bad response: 404 NOT FOUND (not 400)
       > FAILED tests/oidc/test_bad_flows.py::test_bad_client[ldap] - webtest.app.AppError: Bad response: 404 NOT FOUND (not 400)
       > FAILED tests/oidc/test_errors.py::test_missing_client_id[ldap] - webtest.app.AppError: Bad response: 404 NOT FOUND (not 400)
       > FAILED tests/oidc/test_errors.py::test_missing_client_id[memory] - webtest.app.AppError: Bad response: 404 NOT FOUND (not 400)
       > FAILED tests/oidc/test_errors.py::test_missing_client_id[sql:postgresql] - webtest.app.AppError: Bad response: 404 NOT FOUND (not 400)
       > FAILED tests/oidc/test_errors.py::test_missing_client_id[sql:sqlite] - webtest.app.AppError: Bad response: 404 NOT FOUND (not 400)
       > FAILED tests/oidc/test_dynamic_client_registration.py::test_client_registration_with_uri_fragments[ldap] - assert {'error': 'in...direct_uris'"} == {'error': 'in...direct_uris'"}
       > FAILED tests/oidc/test_dynamic_client_registration.py::test_client_registration_with_uri_fragments[memory] - assert {'error': 'in...direct_uris'"} == {'error': 'in...direct_uris'"}
       > FAILED tests/oidc/test_errors.py::test_invalid_client[ldap] - webtest.app.AppError: Bad response: 404 NOT FOUND (not 400)
       > FAILED tests/oidc/test_errors.py::test_invalid_client[memory] - webtest.app.AppError: Bad response: 404 NOT FOUND (not 400)
       > FAILED tests/oidc/test_errors.py::test_invalid_client[sql:postgresql] - webtest.app.AppError: Bad response: 404 NOT FOUND (not 400)
       > FAILED tests/oidc/test_errors.py::test_invalid_client[sql:sqlite] - webtest.app.AppError: Bad response: 404 NOT FOUND (not 400)
       > FAILED tests/oidc/test_dynamic_client_registration.py::test_client_registration_with_uri_fragments[sql:postgresql] - assert {'error': 'in...direct_uris'"} == {'error': 'in...direct_uris'"}
       > FAILED tests/oidc/test_dynamic_client_registration.py::test_client_registration_with_uri_fragments[sql:sqlite] - assert {'error': 'in...direct_uris'"} == {'error': 'in...direct_uris'"}
       > FAILED tests/oidc/test_dynamic_client_registration.py::test_client_registration_with_jwks[ldap] - webtest.app.AppError: Bad response: 400 BAD REQUEST (not 201)
       > FAILED tests/oidc/test_dynamic_client_registration.py::test_client_registration_with_jwks[memory] - webtest.app.AppError: Bad response: 400 BAD REQUEST (not 201)
       > FAILED tests/oidc/test_dynamic_client_registration.py::test_client_registration_with_jwks[sql:postgresql] - webtest.app.AppError: Bad response: 400 BAD REQUEST (not 201)
       > FAILED tests/oidc/test_dynamic_client_registration.py::test_client_registration_with_jwks[sql:sqlite] - webtest.app.AppError: Bad response: 400 BAD REQUEST (not 201)
       > FAILED tests/oidc/test_jwt_client_authentication.py::test_same_jti_twice[ldap] - assert {'error': 'in...used before.'} == {'error': 'in... claim 'jti'"}
       > FAILED tests/oidc/test_jwt_client_authentication.py::test_same_jti_twice[memory] - assert {'error': 'in...used before.'} == {'error': 'in... claim 'jti'"}
       > FAILED tests/oidc/test_jwt_client_authentication.py::test_same_jti_twice[sql:postgresql] - assert {'error': 'in...used before.'} == {'error': 'in... claim 'jti'"}
       > FAILED tests/oidc/test_jwt_client_authentication.py::test_same_jti_twice[sql:sqlite] - assert {'error': 'in...used before.'} == {'error': 'in... claim 'jti'"}
       > ==== 28 failed, 3717 passed, 85 skipped, 2402 warnings in 134.45s (0:02:14) ====
       For full logs, run:
             nix log /nix/store/qzn17ayr7ah3miyxfnkawp21zna8vnvp-canaille-0.2.7.drv
```
