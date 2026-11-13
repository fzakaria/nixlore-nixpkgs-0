From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-buildpackage: 0.9.39 -> 0.9.43
Date: Fri, 13 Nov 2026 11:47:57 +0000
Message-ID: <582747.rc4562890097@nixpkgs.nixlore.dev>
In-Reply-To: <582747.rc4525815119@nixpkgs.nixlore.dev>
References: <582747@nixpkgs.nixlore.dev> <582747.rc4525815119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582747#discussion_r4562890097
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-buildpackage/package.nix b/pkgs/by-name/gi/git-buildpackage/package.nix
> @@ -8,30 +8,39 @@
> [...]
> +    substituteInPlace gbp/command_wrappers.py gbp/deb/changelog.py \
> +      --replace-fail "/bin/true" "${lib.getExe' coreutils "true"}"
> +
> +    substituteInPlace gbp/deb/__init__.py \
> +      --replace-fail "/usr/bin/dpkg" "${lib.getExe dpkg}"
> +
> +    substituteInPlace tests/test_12_deb.py \
> +      --replace-fail "/tmp" "/build"

no, its is just a test, that does not propagate, but there are hardcoded asserts that assume they are running from `/tmp` while they are running from `/build`, at least in the sandbox in x86_64-linux.

Without this substituteInPlace:
```python
_______________________ Test30DscFile.test_dscfile_parse _______________________

self = <tests.test_12_deb.Test30DscFile testMethod=test_dscfile_parse>

    def test_dscfile_parse(self):
        """Test parsing a valid dsc file"""
        dsc = DscFile.parse(self.dscfile.name)
        self.assertEqual(dsc.version, '0.9.12-4')
        self.assertEqual(dsc.native, False)
        self.assertEqual(os.path.basename(dsc.tgz), 'libvirt_0.9.12.orig.tar.gz')
        self.assertEqual(os.path.basename(dsc.diff), '')
        self.assertEqual(os.path.basename(dsc.deb_tgz), 'libvirt_0.9.12-4.debian.tar.gz')
        for s in ['foo', 'bar', 'upper-CASE']:
            self.assertEqual(os.path.basename(dsc.additional_tarballs[s]),
                             'libvirt_0.9.12.orig-%s.tar.gz' % s)
>       self.assertEqual(sorted(dsc.sigs), ['/tmp/libvirt_0.9.12.orig-bar.tar.gz.asc',
                                            '/tmp/libvirt_0.9.12.orig-foo.tar.gz.asc',
                                            '/tmp/libvirt_0.9.12.orig.tar.gz.asc'])
E       AssertionError: Lists differ: ['/build/libvirt_0.9.12.orig-bar.tar.gz.asc'[82 chars]asc'] != ['/tmp/libvirt_0.9.12.orig-bar.tar.gz.asc', [76 chars]asc>
E       
E       First differing element 0:
E       '/build/libvirt_0.9.12.orig-bar.tar.gz.asc'
E       '/tmp/libvirt_0.9.12.orig-bar.tar.gz.asc'
E       
E       - ['/build/libvirt_0.9.12.orig-bar.tar.gz.asc',
E       ?    ^^^^^
E       
E       + ['/tmp/libvirt_0.9.12.orig-bar.tar.gz.asc',
E       ?    ^^^
E       
E       -  '/build/libvirt_0.9.12.orig-foo.tar.gz.asc',
E       ?    ^^^^^
E       
E       +  '/tmp/libvirt_0.9.12.orig-foo.tar.gz.asc',
E       ?    ^^^
E       
E       -  '/build/libvirt_0.9.12.orig.tar.gz.asc']
E       ?    ^^^^^
E       
E       +  '/tmp/libvirt_0.9.12.orig.tar.gz.asc']
E       ?    ^^^
```
With `mktemp -d`:
```python
=================================== FAILURES ===================================
_______________________ Test30DscFile.test_dscfile_parse _______________________

self = <tests.test_12_deb.Test30DscFile testMethod=test_dscfile_parse>

    def test_dscfile_parse(self):
        """Test parsing a valid dsc file"""
        dsc = DscFile.parse(self.dscfile.name)
        self.assertEqual(dsc.version, '0.9.12-4')
        self.assertEqual(dsc.native, False)
        self.assertEqual(os.path.basename(dsc.tgz), 'libvirt_0.9.12.orig.tar.gz')
        self.assertEqual(os.path.basename(dsc.diff), '')
        self.assertEqual(os.path.basename(dsc.deb_tgz), 'libvirt_0.9.12-4.debian.tar.gz')
        for s in ['foo', 'bar', 'upper-CASE']:
            self.assertEqual(os.path.basename(dsc.additional_tarballs[s]),
                             'libvirt_0.9.12.orig-%s.tar.gz' % s)
>       self.assertEqual(sorted(dsc.sigs), ['/build/tmp.RqZyZuaMjI/libvirt_0.9.12.orig-bar.tar.gz.asc',
                                            '/build/tmp.RqZyZuaMjI/libvirt_0.9.12.orig-foo.tar.gz.asc',
                                            '/build/tmp.RqZyZuaMjI/libvirt_0.9.12.orig.tar.gz.asc'])
E       AssertionError: Lists differ: ['/build/libvirt_0.9.12.orig-bar.tar.gz.asc', '/bu[76 chars]asc'] != ['/build/tmp.RqZyZuaMjI/libvirt_0.9.12.orig-bar.ta[>
E       
E       First differing element 0:
E       '/build/libvirt_0.9.12.orig-bar.tar.gz.asc'
E       '/build/tmp.RqZyZuaMjI/libvirt_0.9.12.orig-bar.tar.gz.asc'
E       
E       - ['/build/libvirt_0.9.12.orig-bar.tar.gz.asc',
E       + ['/build/tmp.RqZyZuaMjI/libvirt_0.9.12.orig-bar.tar.gz.asc',
E       ?         +++++++++++++++
E       
E       -  '/build/libvirt_0.9.12.orig-foo.tar.gz.asc',
E       +  '/build/tmp.RqZyZuaMjI/libvirt_0.9.12.orig-foo.tar.gz.asc',
E       ?         +++++++++++++++
E       
E       -  '/build/libvirt_0.9.12.orig.tar.gz.asc']
E       +  '/build/tmp.RqZyZuaMjI/libvirt_0.9.12.orig.tar.gz.asc']
E       ?         +++++++++++++++

tests/test_12_deb.py:90: AssertionError
```
