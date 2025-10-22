From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fritz-exporter: 2.5.2 -> 2.6.0
Date: Wed, 22 Oct 2025 11:01:10 +0000
Message-ID: <454486.c3431807988@nixpkgs.nixlore.dev>
In-Reply-To: <454486@nixpkgs.nixlore.dev>
References: <454486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454486#issuecomment-3431807988
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks `x86_64-darwin`, but not sure if that also affects `aarch64-darwin` as that has broken reverse dependencies:

## `nixpkgs-review` result for [#454486](https://github.com/NixOS/nixpkgs/pull/454486)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454486`
Commit: [`64760444d55949ecef7d9557d67ff39a3794e285`](https://github.com/NixOS/nixpkgs/commit/64760444d55949ecef7d9557d67ff39a3794e285) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/64760444d55949ecef7d9557d67ff39a3794e285..pull/454486/head))
Merge: [`8e960a0013385d81c6b3d7bae34da7e4c1801fdd`](https://github.com/NixOS/nixpkgs/commit/8e960a0013385d81c6b3d7bae34da7e4c1801fdd)

Logs: https://github.com/jopejoe1/nixpkgs-review-gha/actions/runs/18713591063

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- fritz-exporter
- fritz-exporter.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- fritz-exporter
- fritz-exporter.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- fritz-exporter
- fritz-exporter.dist

---

Error logs: `x86_64-darwin`

fritz-exporter
<pre>DEBUG    fritzexporter.fritzcapability:fritzcapabilities.py:742 WLANCapability._generateMetricValues fetching metrics for repeater-wohnzimmer: 0
DEBUG    fritzexporter.fritzcapability:fritzcapabilities.py:734 WLANConfigurationInfo._generateMetricValues checking WLAN 1 (enabled: True) on repeater-wohnzimmer
DEBUG    fritzexporter.fritzcapability:fritzcapabilities.py:742 WLANCapability._generateMetricValues fetching metrics for repeater-wohnzimmer: 1
DEBUG    fritzexporter.fritzcapability:fritzcapabilities.py:734 WLANConfigurationInfo._generateMetricValues checking WLAN 2 (enabled: True) on repeater-wohnzimmer
DEBUG    fritzexporter.fritzcapability:fritzcapabilities.py:742 WLANCapability._generateMetricValues fetching metrics for repeater-wohnzimmer: 2
DEBUG    fritzexporter.fritzcapability:fritzcapabilities.py:734 WLANConfigurationInfo._generateMetricValues checking WLAN 3 (enabled: False) on repeater-wohnzimmer
DEBUG    fritzexporter.fritzcapability:fritzcapabilities.py:83 Fetching HostInfo metrics for fritz.box: False
DEBUG    fritzexporter.fritzcapability:fritzcapabilities.py:83 Fetching HostInfo metrics for repeater-wohnzimmer: False
DEBUG    fritzexporter.fritzcapability:fritzcapabilities.py:83 Fetching HomeAutomation metrics for fritz.box: True
DEBUG    fritzexporter.fritzcapability:fritzcapabilities.py:1217 Fetching home automation device information for index 0
DEBUG    fritzexporter.fritzcapability:fritzcapabilities.py:1217 Fetching home automation device information for index 1
DEBUG    fritzexporter.fritzcapability:fritzcapabilities.py:1223 Got IndexError for index 1, stopping
DEBUG    fritzexporter.fritzcapability:fritzcapabilities.py:83 Fetching HomeAutomation metrics for repeater-wohnzimmer: True
DEBUG    fritzexporter.fritzcapability:fritzcapabilities.py:1217 Fetching home automation device information for index 0
DEBUG    fritzexporter.fritzcapability:fritzcapabilities.py:1217 Fetching home automation device information for index 1
DEBUG    fritzexporter.fritzcapability:fritzcapabilities.py:1223 Got IndexError for index 1, stopping
INFO     fritzexporter:__main__.py:118 Starting listener at 127.0.0.1:9787
=========================== short test summary info ============================
FAILED tests/test_main.py::Test_Main::test_valid_args_run_clean - PermissionError: [Errno 1] Operation not permitted
========================= 1 failed, 63 passed in 2.48s =========================</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- fritz-exporter
- fritz-exporter.dist
