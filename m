From: "robertjakub" <robertjakub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calendar-cli: fix build on darwin
Date: Sat, 04 Jul 2026 20:48:44 +0000
Message-ID: <497560.c4883763869@nixpkgs.nixlore.dev>
In-Reply-To: <497560@nixpkgs.nixlore.dev>
References: <497560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497560#issuecomment-4883763869
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > unfortunately, the test cleans the os.environ (including the $HOME)
>>
> > Why don't we patch the test to keep $HOME?
>
> This is not as straightforward as it seems. The test attempts to initialize a client without environment variables or a configuration file, in which case it should return None. We need to investigate why the open function (via pyfakefs) is interpreting the configuration file as a directory.
> Additionally, I need to verify whether the caldav package (and the test) also fails to build on Linux, or if this issue is specific to Darwin.

This issue is specific to Darwin. When $HOME is cleared, `os.environ.get('HOME', '/')` falls back to "/", resulting in paths such as `//.config/caldav/configure.conf`. Instead of raising a `FileNotFoundError`, `open(fn, "rb")` triggers Errno 21 (Is a directory). This occurs because `pyfakefs` natively tracks `/.config` as an internal virtual directory on macOS to satisfy system temporary requirements. Due to how `pyfakefs` processes absolute path matching, it treats uncreated sub-elements of this system path as directory hooks rather than missing file references.

The recommended approach is to initialize a new, empty $HOME directory rather than utilizing the existing one, as this prevents interference from residual configuration files.

```
$ command cat test.patch 
diff -Naur caldav-3.2.1.orig/tests/test_caldav.py caldav-3.2.1/tests/test_caldav.py
--- caldav-3.2.1.orig/tests/test_caldav.py	2026-05-28 14:32:52.000000000 +0200
+++ caldav-3.2.1/tests/test_caldav.py	2026-07-04 22:15:51.643400969 +0200
@@ -574,7 +574,8 @@
     and no config file is present."""
     from unittest.mock import patch
 
-    with patch.dict(os.environ, {}, clear=True):
+    fs.create_dir("/not-exist")
+    with patch.dict(os.environ, {"HOME": "/not-exist"}, clear=True):
         result = get_davclient()
     assert result is None
```

see: https://github.com/robertjakub/nixdev/tree/343cb867f1c1b53db658e63c30e961286dcf7f6a/caldav
