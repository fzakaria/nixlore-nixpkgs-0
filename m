From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libreoffice-collabora
Date: Mon, 02 Feb 2026 16:57:52 +0000
Message-ID: <453652.c3836485162@nixpkgs.nixlore.dev>
In-Reply-To: <453652@nixpkgs.nixlore.dev>
References: <453652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453652#issuecomment-3836485162
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is happening again, exactly the same error: https://hydra.nixos.org/build/320484752

```
/nix/store/f43k3lffqlz3n864inxz8zf28jvks1q6-bash-interactive-5.3p3/bin/bash: line 1: 229961 Segmentation fault         (core dumped) ( MAX_CONCURRENCY=4 MOZILLA_CERTIFICATE_FOLDER=dbm: SAL_DISABLE_SYNCHRONOUS_PRINTER_DETECTION=1 SAL_USE_VCLPLUGIN=svp LIBO_LANG=C LD_LIBRARY_PATH=${LD_LIBRARY_PATH:+$LD_LIBRARY_PATH:}"$I/program:$I/program":$W/UnpackedTarball/cppunit/src/cppunit/.libs LO_RUNNING_UNIT_TEST=1 $W/LinkTarget/Executable/cppunittester $W/LinkTarget/CppunitTest/libtest_salhelper_testapi.so --headless "-env:BRAND_BASE_DIR=file://$S/instdir" "-env:BRAND_SHARE_SUBDIR=share" "-env:BRAND_SHARE_RESOURCE_SUBDIR=program/resource" "-env:UserInstallation=file://$W/CppunitTest/salhelper_testapi.test.user" "-env:CPPUNITTESTTARGET=$W/CppunitTest/salhelper_testapi.test" ) > $W/CppunitTest/salhelper_testapi.test.log 2>&1
[_RUN_____] (anonymous namespace)::Test::testCondition
(anonymous namespace)::Test::testCondition finished in: 0ms
[_RUN_____] (anonymous namespace)::Test::testConditionWaiterTimedout
(anonymous namespace)::Test::testConditionWaiterTimedout finished in: 0ms
[_RUN_____] (anonymous namespace)::Test::testORealDynamicLoader
(anonymous namespace)::Test::testORealDynamicLoader finished in: 0ms
[_RUN_____] (anonymous namespace)::Test::testSimpleReferenceObject
(anonymous namespace)::Test::testSimpleReferenceObject finished in: 0ms
[_RUN_____] (anonymous namespace)::Test::testDerivedCondition
(anonymous namespace)::Test::testDerivedCondition finished in: 0ms
[_RUN_____] (anonymous namespace)::Test::testDerivedConditionWaiterTimedout
(anonymous namespace)::Test::testDerivedConditionWaiterTimedout finished in: 0ms
[_RUN_____] (anonymous namespace)::Test::testDerivedSimpleReferenceObject
(anonymous namespace)::Test::testDerivedSimpleReferenceObject finished in: 0ms
[_RUN_____] (anonymous namespace)::TimerTest::test
(anonymous namespace)::TimerTest::test finished in: 1ms
OK (8)

No core file identified in directory /build/core/workdir/CppunitTest/salhelper_testapi.test.core
To show backtraces for crashes during test execution,
enable core files with:

   ulimit -c unlimited


Error: a unit test failed, please do one of:

make CppunitTest_salhelper_testapi CPPUNITTRACE="gdb --args"
    # for interactive debugging on Linux
make CppunitTest_salhelper_testapi VALGRIND=memcheck
    # for memory checking
make CppunitTest_salhelper_testapi DEBUGCPPUNIT=TRUE
    # for exception catching

You can limit the execution to just one particular test by:

make CPPUNIT_TEST_NAME="testXYZ" ...above mentioned params...

make[1]: *** [/build/core/solenv/gbuild/CppunitTest.mk:128: /build/core/workdir/CppunitTest/salhelper_testapi.test] Error 1
```
