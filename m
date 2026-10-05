From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libvirt: remove unneeded inputs + cleanup
Date: Mon, 05 Oct 2026 10:38:33 +0000
Message-ID: <563882.c5992804098@nixpkgs.nixlore.dev>
In-Reply-To: <563882@nixpkgs.nixlore.dev>
References: <563882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563882#issuecomment-5992804098
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 563882`
Commit: `208493bf11c4cb7906e3e87eee6a439b54ef586a`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- python313Packages.libvirt-python

  ✅ 13 packages built:

- libvirt
- libvirt-glib
- ocamlPackages.ocaml_libvirt (ocamlPackages_latest.ocaml_libvirt)
- perlPackages.SysVirt (perl5Packages.SysVirt)
- podman-bootc
- prometheus-libvirt-exporter
- python314Packages.libvirt-python
- rubyPackages.ruby-libvirt (rubyPackages_3_4.ruby-libvirt)
- rubyPackages_3_3.ruby-libvirt
- rubyPackages_4_0.ruby-libvirt
- appvm
- virt-viewer
- virt-manager

---

python313Packages.libvirt-python
<pre>E           libvirt.libvirtError: internal error: Unable to initialize libxml2 schema types

/nix/store/0jar21hij8a1gjjkxa0gdx3sa0nbwy04-python3.13-libvirt-python-12.7.0/lib/python3.13/site-packages/libvirt.py:1332: libvirtError
___________ TestLibvirtDomainLifecycle.testDomainIDReturnsValidValue ___________

self = &lt;test_domain_lifecycle.TestLibvirtDomainLifecycle testMethod=testDomainIDReturnsValidValue&gt;

    def testDomainIDReturnsValidValue(self):
        dom_id = self.dom.ID()

        # In test:///default driver, the test domain is always active with ID &gt;= 0
        self.assertIsInstance(dom_id, int)
&gt;       self.assertGreaterEqual(dom_id, 0)
E       AssertionError: -1 not greater than or equal to 0

tests/test_domain_lifecycle.py:89: AssertionError
=========================== short test summary info ============================
FAILED tests/test_domain_checkpoint.py::TestLibvirtDomainCheckpoint::testCheckpointCreate - libvirt.libvirtError: internal error: Unable to initialize libxml2 schema t...
FAILED tests/test_domain_lifecycle.py::TestLibvirtDomainLifecycle::testDomainIDReturnsValidValue - AssertionError: -1 not greater than or equal to 0
=================== 2 failed, 124 passed, 3 skipped in 0.54s ===================</pre>
