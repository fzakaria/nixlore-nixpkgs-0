From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Wed, 11 Mar 2026 17:01:33 +0000
Message-ID: <494583.c4040700615@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4040700615
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still not certain about why `aarch64-linux` is failing on OfBorg, but one thing I see in `aarch64-linux` that I don't see in `x86_64-linux` is the following:
```

ceph # [ 2494.135993] ceph-mgr[6574]: 2026-03-11T14:16:47.688+0000 ffffaaff9020 -1 mgr[py] Traceback (most recent call last):
ceph # [ 2494.143959] ceph-mgr[6574]:   File "/nix/store/x99ar7j542mx57aqb1l6vhj4y7c0sghy-ceph-20.2.0-lib/lib/ceph/mgr/cephadm/__init__.py", line 1, in <module>
ceph # [ 2494.159283] ceph-mgr[6574]:     from .module import CephadmOrchestrator
ceph # [ 2494.170629] ceph-mgr[6574]:   File "/nix/store/x99ar7j542mx57aqb1l6vhj4y7c0sghy-ceph-20.2.0-lib/lib/ceph/mgr/cephadm/module.py", line 19, in <module>
ceph # [ 2494.253438] ceph-mgr[6574]:     from cephadm.cert_mgr import CertMgr
ceph # [ 2494.255286] ceph-mgr[6574]:   File "/nix/store/x99ar7j542mx57aqb1l6vhj4y7c0sghy-ceph-20.2.0-lib/lib/ceph/mgr/cephadm/cert_mgr.py", line 4, in <module>
ceph # [ 2494.271710] ceph-mgr[6574]:     from cephadm.ssl_cert_utils import SSLCerts, SSLConfigException
ceph # [ 2494.279535] ceph-mgr[6574]:   File "/nix/store/x99ar7j542mx57aqb1l6vhj4y7c0sghy-ceph-20.2.0-lib/lib/ceph/mgr/cephadm/ssl_cert_utils.py", line 6, in <module>
ceph # [ 2494.287563] ceph-mgr[6574]:     from cryptography import x509
ceph # [ 2494.305215] ceph-mgr[6574]:   File "/nix/store/jw98hfd6bkvs62i8srnrmsqrimxcsnw8-python3-3.12.13-env/lib/python3.12/site-packages/cryptography/x509/__init__.py", line 7, in <module>
ceph # [ 2494.307257] ceph-mgr[6574]:     from cryptography.x509 import certificate_transparency, verification
ceph # [ 2494.326931] ceph-mgr[6574]:   File "/nix/store/jw98hfd6bkvs62i8srnrmsqrimxcsnw8-python3-3.12.13-env/lib/python3.12/site-packages/cryptography/x509/certificate_transparency.py", line 8, in <module>
ceph # [ 2494.331413] ceph-mgr[6574]:     from cryptography.hazmat.bindings._rust import x509 as rust_x509
ceph # [ 2494.341641] ceph-mgr[6574]: ImportError: PyO3 modules do not yet support subinterpreters, see https://github.com/PyO3/pyo3/issues/576
```
I was under the impression that Ceph had fixed this. Is the fix specific to `x86_64-linux`?
