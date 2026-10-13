From: "jfroche" <jfroche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opentelemetry-cpp: run tests without the network-access disable patch
Date: Tue, 13 Oct 2026 08:18:19 +0000
Message-ID: <573523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573523
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to the review comment I left on https://github.com/NixOS/nixpkgs/pull/564717#pullrequestreview-5342008921

`0001-Disable-tests-requiring-network-access.patch` is misnamed: the tests it disables do not reach the network. They bind `127.0.0.1`, which works fine in the nix sandbox.

They failed for a different reason. `gtest_add_tests` registers every gtest case as its own ctest test, nixpkgs' cmake setup-hook sets `CTEST_PARALLEL_LEVEL=$NIX_BUILD_CORES`, and several cases within a single binary share a hardcoded port (e.g. `constexpr int HTTP_PORT{19000}` in `curl_http_test.cc`).
Run concurrently, they fight over the port and fail.

So the patch is replaced with a ctest `RESOURCE_LOCK` that actually bind a fixed port in multiple cases:

- `curl_http_test` is using port 19000
- prometheus `exporter_test` is using port 9464, bound by the prometheus-cpp `Exposer` that the exporter constructor starts

`RESOURCE_LOCK` is a named mutex between tests: cases holding the same lock never run concurrently.
Using two distinct lock names keeps the two groups parallel with each other and with everything else.

Wall clock stays at ~27s, versus ~92s for a fully serial run.

---

This change and PR description were prepared with Claude Code (Claude Opus 5.5), and reviewed by me before submission per the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/573523
base-commit: db81a1d5ba9fc2b2ac5305557a7342a594e709e4
