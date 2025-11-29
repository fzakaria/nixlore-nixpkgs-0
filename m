From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: Build with Python 3.12
Date: Sat, 29 Nov 2025 21:05:01 +0000
Message-ID: <455889.c3591938509@nixpkgs.nixlore.dev>
In-Reply-To: <455889@nixpkgs.nixlore.dev>
References: <455889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455889#issuecomment-3591938509
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got patches applying cleanly on https://github.com/numinit/nixpkgs/commit/4d74cd27eecdf00ee0df38fbc700e41ee2a183c5; still debugging a `ModuleNotFoundError: No module named 'ceph.cryptotools'` error from `ceph.tests` but this is at least progress.

Edit: Still some errors that cause tests to time out, but it got further with [these](https://github.com/numinit/nixpkgs/commit/76a43f82c31f7f218ed667ddd7e1b1681ec59f13):

- `ERROR:root:Module 'xmltodict' is not installed.`
- `ceph/mgr/cephadm/ssl_cert_utils.py`: `from cryptography import x509` throws `ImportError: PyO3 modules do not yet support subinterpreters, see https://github.com/PyO3/pyo3/issues/576` which breaks cephadm

Wondering if we should use [aur-ceph](https://github.com/bazaah/aur-ceph/) patches or [proxmox](https://github.com/proxmox/ceph/blob/master/patches/) but proxmox also has a lot of them.
