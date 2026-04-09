From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Thu, 09 Apr 2026 14:14:01 +0000
Message-ID: <494583.r4082389230@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#pullrequestreview-4082389230
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I read all the code now, LGTM. I added some mini requests, and the following; good to merge after that.

---

I think it would be good to comment somewhere in `ceph.nix` that it's still expected that one gets `ImportError: PyO3 modules do not yet support subinterpreters, see https://github.com/PyO3/pyo3/issues/576` specifically for `cephadm` as shown in the test output below:
```
monA # [    9.217214] ceph-mgr[1055]: Improvements in the case of bugs are welcome, but is not on the NumPy roadmap, and full support may require significant effort to achieve.
monA # [    9.218582] ceph-mgr[1055]:   from numpy import __version__ as __numpy_version__
monA # [   16.482839] ceph-mgr[1055]: Failed to import NVMeoFClient and related components: cannot import name 'NVMeoFClient' from 'dashboard.services.nvmeof_client' (/nix/store/kdcb6i2azjcv8wg93pjnp8k2d1mlhr4b-ceph-20.2.1-lib/lib/ceph/mgr/dashboard/services/nvmeof_client.py)
monA # [   18.364272] ceph-mgr[1055]: 2026-04-08T12:30:56.244+0000 7f7cc5e77900 -1 mgr[py] Module not found: 'cephadm'
monA # [   18.369191] ceph-mgr[1055]: 2026-04-08T12:30:56.246+0000 7f7cc5e77900 -1 mgr[py] Traceback (most recent call last):
monA # [   18.370630] ceph-mgr[1055]:   File "/nix/store/kdcb6i2azjcv8wg93pjnp8k2d1mlhr4b-ceph-20.2.1-lib/lib/ceph/mgr/cephadm/__init__.py", line 1, in <module>
monA # [   18.372311] ceph-mgr[1055]:     from .module import CephadmOrchestrator
monA # [   18.374088] ceph-mgr[1055]:   File "/nix/store/kdcb6i2azjcv8wg93pjnp8k2d1mlhr4b-ceph-20.2.1-lib/lib/ceph/mgr/cephadm/module.py", line 19, in <module>
monA # [   18.375306] ceph-mgr[1055]:     from cephadm.cert_mgr import CertMgr
monA # [   18.375949] ceph-mgr[1055]:   File "/nix/store/kdcb6i2azjcv8wg93pjnp8k2d1mlhr4b-ceph-20.2.1-lib/lib/ceph/mgr/cephadm/cert_mgr.py", line 4, in <module>
monA # [   18.377294] ceph-mgr[1055]:     from cephadm.ssl_cert_utils import SSLCerts, SSLConfigException
monA # [   18.378163] ceph-mgr[1055]:   File "/nix/store/kdcb6i2azjcv8wg93pjnp8k2d1mlhr4b-ceph-20.2.1-lib/lib/ceph/mgr/cephadm/ssl_cert_utils.py", line 6, in <module>
monA # [   18.379390] ceph-mgr[1055]:     from cryptography import x509
monA # [   18.379988] ceph-mgr[1055]:   File "/nix/store/6dazihylnqpwr0vq5qk9j7ymv5yypqws-python3-3.12.13-env/lib/python3.12/site-packages/cryptography/x509/__init__.py", line 7, in <module>
monA # [   18.383124] ceph-mgr[1055]:     from cryptography.x509 import certificate_transparency, verification
monA # [   18.384022] ceph-mgr[1055]:   File "/nix/store/6dazihylnqpwr0vq5qk9j7ymv5yypqws-python3-3.12.13-env/lib/python3.12/site-packages/cryptography/x509/certificate_transparency.py", line 8, in <module>
monA # [   18.385544] ceph-mgr[1055]:     from cryptography.hazmat.bindings._rust import x509 as rust_x509
monA # [   18.386357] ceph-mgr[1055]: ImportError: PyO3 modules do not yet support subinterpreters, see https://github.com/PyO3/pyo3/issues/576
monA # [   18.387423] ceph-mgr[1055]: 2026-04-08T12:30:56.249+0000 7f7cc5e77900 -1 mgr[py] Class not found in module 'cephadm'
monA # [   18.388379] ceph-mgr[1055]: 2026-04-08T12:30:56.249+0000 7f7cc5e77900 -1 mgr[py] Error loading module 'cephadm': (2) No such file or directory
monA # [   23.857951] ceph-mgr[1055]: 2026-04-08T12:31:01.739+0000 7f7cc5e77900 -1 log_channel(cluster) log [ERR] : Failed to load ceph-mgr modules: cephadm
```
Perhaps linking to here.

So that one doesn't have to search through all the PRs to gather the info when observing it, but has the latest knowledge straight in the code.
