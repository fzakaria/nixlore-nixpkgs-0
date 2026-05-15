From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lomiri-qt6.lomiri-thumbnailer
Date: Fri, 15 May 2026 16:11:07 +0000
Message-ID: <520537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520537
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. Build `lomiri-qt6.lomiri-thumbnailer` on Nixpkgs master.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/327036222

### Relevant log output

```console
3/25 Test  #3: dbus .........................................***Failed   48.59 sec
[...]
[ RUN      ] DBusTest.video_image
thumbnailer-service: [11:21:02.883] Initializing
thumbnailer-service: [11:21:02.893] Warning: Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
thumbnailer-service: [11:21:02.895] cache version update from 0 to 2
thumbnailer-service: [11:21:02.895] cleared all caches
thumbnailer-service: [11:21:02.906] image cache:     0 entries, 0 bytes, hit rate 0.00 (0/0), avg hit run 0.00, avg miss run 0.00
thumbnailer-service: [11:21:02.906] thumbnail cache: 0 entries, 0 bytes, hit rate 0.00 (0/0), avg hit run 0.00, avg miss run 0.00
thumbnailer-service: [11:21:02.906] failure cache:   0 entries, 0 bytes, hit rate 0.00 (0/0), avg hit run 0.00, avg miss run 0.00
thumbnailer-service: [11:21:03.744] Critical: LocalThumbnailRequest::fetch(): ImageExtractor::read(): broken pipe
thumbnailer-service: [11:21:03.745] Warning: "Handler::createFinished(): could not get thumbnail for thumbnail: /build/source/tests/media/testvideo.ogg (256,256): ERROR"
thumbnailer-service: [11:21:03.745] "thumbnail: /build/source/tests/media/testvideo.ogg (256,256): 0.835114 [q: 0.000001, d: 0.826042] sec (ERROR)"
/build/source/tests/dbus/dbus_test.cpp:56: Failure
Value of: reply.isValid()
  Actual: false
Expected: true
com.lomiri.Thumbnailer.Error.Failed: Handler::createFinished(): could not get thumbnail for thumbnail: /build/source/tests/media/testvideo.ogg (256,256): ERROR

unknown file: Failure
C++ exception with description "load_image(): cannot close pixbuf loader: Unrecognized image file format" thrown in the test body.

thumbnailer-service: [11:21:03.751] Exiting
[  FAILED  ] DBusTest.video_image (1112 ms)

[...]

 9/25 Test #10: lomiri-thumbnailer-qt6 .......................***Failed   40.27 sec
[...]
[ RUN      ] LibThumbnailerTest.video_image
thumbnailer-service: [11:22:09.968] Initializing
thumbnailer-service: [11:22:09.969] Warning: Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
thumbnailer-service: [11:22:09.971] cache version update from 0 to 2
thumbnailer-service: [11:22:09.974] cleared all caches
thumbnailer-service: [11:22:09.982] image cache:     0 entries, 0 bytes, hit rate 0.00 (0/0), avg hit run 0.00, avg miss run 0.00
thumbnailer-service: [11:22:09.982] thumbnail cache: 0 entries, 0 bytes, hit rate 0.00 (0/0), avg hit run 0.00, avg miss run 0.00
thumbnailer-service: [11:22:09.982] failure cache:   0 entries, 0 bytes, hit rate 0.00 (0/0), avg hit run 0.00, avg miss run 0.00
thumbnailer-service: [11:22:10.877] Critical: LocalThumbnailRequest::fetch(): ImageExtractor::read(): broken pipe
thumbnailer-service: [11:22:10.890] Warning: "Handler::createFinished(): could not get thumbnail for thumbnail: FD 22 (256,256): ERROR"
thumbnailer-service: [11:22:10.891] "thumbnail: FD 22 (256,256): 0.907247 [d: 0.885077] sec (ERROR)"
/build/source/tests/liblomiri-thumbnailer-qt/liblomiri-thumbnailer-qt_test.cpp:346: Failure
Value of: reply->isValid()
  Actual: false
Expected: true

/build/source/tests/liblomiri-thumbnailer-qt/liblomiri-thumbnailer-qt_test.cpp:347: Failure
Expected equality of these values:
  QString()
    Which is: 
  reply->errorMessage()
    Which is: Thumbnailer: RequestImpl::dbusCallFinished(): D-Bus error: Handler::createFinished(): could not get thumbnail for thumbnail: FD 22 (256,256): ERROR

[...]

14/25 Test #15: thumbnailer-admin ............................***Failed   11.67 sec
[...]
[ RUN      ] AdminTest.clear_and_clear_stats
thumbnailer-service: [11:23:00.884] Initializing

(process:9389): GLib-GIO-CRITICAL **: 11:23:00.895: g_settings_schema_source_lookup: assertion 'source != NULL' failed
thumbnailer-service: [11:23:00.895] Critical: The schema com.lomiri.Thumbnailer is missing

(process:9389): GLib-GIO-CRITICAL **: 11:23:00.895: g_settings_schema_source_lookup: assertion 'source != NULL' failed
thumbnailer-service: [11:23:00.895] Critical: The schema com.lomiri.Thumbnailer is missing
thumbnailer-service: [11:23:00.896] cache version update from 0 to 2
thumbnailer-service: [11:23:00.896] cleared all caches

(process:9389): GLib-GIO-CRITICAL **: 11:23:00.896: g_settings_schema_source_lookup: assertion 'source != NULL' failed
thumbnailer-service: [11:23:00.896] Critical: The schema com.lomiri.Thumbnailer is missing
thumbnailer-service: [11:23:00.906] image cache:     0 entries, 0 bytes, hit rate 0.00 (0/0), avg hit run 0.00, avg miss run 0.00
thumbnailer-service: [11:23:00.906] thumbnail cache: 0 entries, 0 bytes, hit rate 0.00 (0/0), avg hit run 0.00, avg miss run 0.00
thumbnailer-service: [11:23:00.906] failure cache:   0 entries, 0 bytes, hit rate 0.00 (0/0), avg hit run 0.00, avg miss run 0.00
thumbnailer-service: [11:23:01.480] Critical: LocalThumbnailRequest::fetch(): ImageExtractor::read(): broken pipe
thumbnailer-service: [11:23:01.481] Warning: "Handler::createFinished(): could not get thumbnail for thumbnail: FD 21 (0,0): ERROR"
thumbnailer-service: [11:23:01.481] "thumbnail: FD 21 (0,0): 0.546439 [d: 0.534826] sec (ERROR)"
/build/source/tests/thumbnailer-admin/thumbnailer-admin_test.cpp:308: Failure
Expected equality of these values:
  0
  ar.run(QStringList{"get", "/build/source/tests/media" "/testvideo.ogg"})
    Which is: 1

thumbnailer-service: [11:23:01.511] "thumbnail: FD 21 (0,0): 0.003139 sec (FAILED PREVIOUSLY)"
/build/source/tests/thumbnailer-admin/thumbnailer-admin_test.cpp:310: Failure
Expected equality of these values:
  0
  ar.run(QStringList{"get", "/build/source/tests/media" "/testvideo.ogg"})
    Which is: 1

thumbnailer-service: [11:23:01.541] "thumbnail: FD 21 (20,20): 0.000391 sec (FAILED PREVIOUSLY)"
/build/source/tests/thumbnailer-admin/thumbnailer-admin_test.cpp:312: Failure
Expected equality of these values:
  0
  ar.run(QStringList{"get", "/build/source/tests/media" "/testvideo.ogg", "--size=20x20"})
    Which is: 1

[...]

The following tests FAILED:
          3 - dbus (Failed)
         10 - lomiri-thumbnailer-qt6 (Failed)
         15 - thumbnailer-admin (Failed)
```

### Additional context

This started to fail after 3690ecca3f6328e1424d3f4241ecc8b4d8a36c2f:

> qt6, pyside6: 6.10 -> 6.11 (#502680)

Reverting 3690ecca3f6328e1424d3f4241ecc8b4d8a36c2f fixes the tests, but is obviously not a solution.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.5, NixOS, 25.11 (Xantusia), 25.11.10684.8fd9daa3db09`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/puna/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/puna/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/puna/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/puna/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/puna/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/lkgz296gqplir9ins76prsflcp9rdcpy-gnome-settings-daemon-49.1/etc/xdg/nix/nix.conf:/nix/store/lkgz296gqplir9ins76prsflcp9rdcpy-gnome-settings-daemon-49.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/bg2bn7f67wwgrdaz3ldpwsf47vh1yqk4-lix-2.94.2/share`
 - channels(bt1cn): `"unstable"`
 - channels(root): `"nixos-25.11, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@OPNA2608 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/520537
