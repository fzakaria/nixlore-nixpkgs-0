From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gcc:_14_=E2=86=92_15?=
Date: Mon, 01 Dec 2025 22:58:59 +0000
Message-ID: <440456.c3599322605@nixpkgs.nixlore.dev>
In-Reply-To: <440456@nixpkgs.nixlore.dev>
References: <440456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440456#issuecomment-3599322605
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just documenting some of these from building a musl system against gcc 15:
- virtualenv: test fail (`tests/unit/test_file_limit.py::test_too_many_open_files - assert 'Too many open files'`)
- mbedtls: test fail (`psa_crypto_pake-suite (Failed)`)
- vde2: something about invalid pointer types with `ssize_fun`
- maria odbc: missing ‘#include \<cstdint>’ i think? fails on `error: ‘uint8_t’ does not name a type`, should be trivial
- opensp: symbol collision with libiberty i think? `error: too many arguments to function ‘getcwd’; expected 0, have 2`
- gfxstream: same as maria thingy, missing cstdint for `uint8_t`
- audio processing: same again, this time for `unint32_t`
- patchutils: needs a bump to 0.4.4, but we have patchutils 3 around still...

https://github.com/user-attachments/assets/2f7dea1b-6812-483e-98fa-470027f97db3

According to @ghpzin over on matrix:
> patchutils, mbedtls, liblapack, opensp, dbus and python313Packages.virtualenv should be musl only (unless they failed with something else)
vde2, gfxstream, unixODBCDrivers.mariadb and webrtc-audio-processing_1 affect both
webrtc-audio-processing_1 had PR with fix somewhere, for other 3 things I have fixes, will do PRs tomorrow.

On top of:
- new musl bootstrap tool archive
- `which`: https://github.com/NixOS/nixpkgs/commit/41cf7647bb04699fc9d7067f0e7b3ed6d99e8804
- `gnumake`: https://github.com/NixOS/nixpkgs/commit/7fa91c674ef4bfb4ba26a3ef41a13f6c036c1631
- `groff` (goes into man-db): https://github.com/NixOS/nixpkgs/commit/9c90d46bf949ab3c38b05d9b58c04294f0e31d71

Of the fallout here, the missing includes look trivial, and the test fails can probably just be skipped. patchutils 0.4.4 fixes issues, but needs a backport of the fixes to the 0.3 branch as we still have old patchutils in use. opensp worries me, the thing is dead upstream since 2005, but is a hard dependency for po4a.

I currently do not have the capacity to draft proper fixes for these, but figured I'd document the breaks more permanently than on matrix.
