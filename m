From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] collabora-desktop: init at 25.04.9.2-2
Date: Fri, 27 Feb 2026 22:21:47 +0000
Message-ID: <485564.c3975448924@nixpkgs.nixlore.dev>
In-Reply-To: <485564@nixpkgs.nixlore.dev>
References: <485564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485564#issuecomment-3975448924
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case it helps, using 98115fc2 and b097075b:
```console
$ jj log -r @-::
@    uvwrymzv Julien Moutinho 4 hours ago b64a1a03 [✓]
├─╮  (empty) (no description set)
│ ◆  utrrmull phanirithvij 9 hours ago collabora-desktop pull/485564@NixOS 98115fc2 [✓]
│ │  collabora-desktop: init at 25.04.8.1-1
│ ~
│
◆  slrxqmww Mitchell Skaggs 6 hours ago push-slrxqmwwpswp@magneticflux b097075b [?]
│  libreoffice: remove `noto-sans` font workaround
~
```
The build fails for me after 3h50 with:
```console
$ nix -L build -f. collabora-desktop
[…]
libreoffice> [_RUN_____] testTdf91378::TestBody
libreoffice> unknown:0:testTdf91378::TestBody
libreoffice> An uncaught UNO exception
libreoffice> - com.sun.star.io.IOException: {Message: "SfxBaseModel::impl_store <file:///build/lu474390rmmcv8.tmp> failed: 0x5032(Error Area:Sfx Class:Create Code:50)", Context: @0x7ffffffd7d80}
libreoffice>
libreoffice> testTdf91378::TestBody finished in: 2483ms
libreoffice> [_RUN_____] testTdf80224::TestBody
libreoffice> /build/co
libreoffice> Error: a unit test failed, please do one of:
libreoffice>
libreoffice> make CppunitTest_sd_export_tests-ooxml2 CPPUNITTRACE="gdb --args"
libreoffice>     # for interactive debugging on Linux
libreoffice> make CppunitTest_sd_export_tests-ooxml2 VALGRIND=memcheck
libreoffice>     # for memory checking
libreoffice> make CppunitTest_sd_export_tests-ooxml2 DEBUGCPPUNIT=TRUE
libreoffice>     # for exception catching
libreoffice>
libreoffice> You can limit the execution to just one particular test by:
libreoffice>
libreoffice> make CPPUNIT_TEST_NAME="testXYZ" ...above mentioned params...
libreoffice>
libreoffice> make[1]: *** [/build/core/solenv/gbuild/CppunitTest.mk:130: /build/core/workdir/CppunitTest/sd_export_tests-ooxml2.test] Error 1
libreoffice> make: *** [Makefile:310: build] Error 2
libreoffice> make: Target 'unitcheck' not remade because of errors.
libreoffice> make: Target 'slowcheck' not remade because of errors
```
