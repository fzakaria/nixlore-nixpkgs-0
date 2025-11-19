From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: fetch patch fixing CVE-2025-12863 in xmlSetTreeDoc
Date: Wed, 19 Nov 2025 10:58:33 +0000
Message-ID: <463018.c3552070876@nixpkgs.nixlore.dev>
In-Reply-To: <463018@nixpkgs.nixlore.dev>
References: <463018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463018#issuecomment-3552070876
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, i can reproduce the failure on `aarch64-linux`.
The more relevant log section:
```
FAIL: LLVM :: tools/llvm-mt/big_merge.test (55427 of 62072)
******************** TEST 'LLVM :: tools/llvm-mt/big_merge.test' FAILED ********************
Exit Code: 1

Command Output (stderr):
--
/build/llvm-src-21.1.2/llvm/build/bin/llvm-mt /manifest /build/llvm-src-21.1.2/llvm/test/tools/llvm-mt/Inputs/trust_info.manifest    /manifest /build/llvm-src-21.1.2/llvm/test/tools/llvm-mt/Inputs/assembly_identity.manifest    /manifest /build/llvm-src-21.1.2/llvm/test/tools/llvm-mt/Inputs/trust_and_identity.manifest    /manifest /build/llvm-src-21.1.2/llvm/test/tools/llvm-mt/Inputs/compatibility.manifest    /manifest  /build/llvm-src-21.1.2/llvm/test/tools/llvm-mt/Inputs/windows_settings.manifest /out:/build/llvm-src-21.1.2/llvm/build/test/tools/llvm-mt/Output/big_merge.test.tmp # RUN: at line 4
+ /build/llvm-src-21.1.2/llvm/build/bin/llvm-mt /manifest /build/llvm-src-21.1.2/llvm/test/tools/llvm-mt/Inputs/trust_info.manifest /manifest /build/llvm-src-21.1.2/llvm/test/tools/llvm-mt/Inputs/assembly_identity.manifest /manifest /build/llvm-src-21.1.2/llvm/test/tools/llvm-mt/Inputs/trust_and_identity.manifest /manifest /build/llvm-src-21.1.2/llvm/test/tools/llvm-mt/Inputs/compatibility.manifest /manifest /build/llvm-src-21.1.2/llvm/test/tools/llvm-mt/Inputs/windows_settings.manifest /out:/build/llvm-src-21.1.2/llvm/build/test/tools/llvm-mt/Output/big_merge.test.tmp
/build/llvm-src-21.1.2/llvm/build/bin/FileCheck /build/llvm-src-21.1.2/llvm/test/tools/llvm-mt/big_merge.test -input-file=/build/llvm-src-21.1.2/llvm/build/test/tools/llvm-mt/Output/big_merge.test.tmp # RUN: at line 9
+ /build/llvm-src-21.1.2/llvm/build/bin/FileCheck /build/llvm-src-21.1.2/llvm/test/tools/llvm-mt/big_merge.test -input-file=/build/llvm-src-21.1.2/llvm/build/test/tools/llvm-mt/Output/big_merge.test.tmp
/build/llvm-src-21.1.2/llvm/test/tools/llvm-mt/big_merge.test:12:13: error: CHECK-NEXT: expected string not found in input
CHECK-NEXT: <assembly xmlns="urn:schemas-microsoft-com:asm.v1" manifestVersion="1.0">
            ^
/build/llvm-src-21.1.2/llvm/build/test/tools/llvm-mt/Output/big_merge.test.tmp:1:39: note: scanning from here
<?xml version="1.0" encoding="UTF-8"?>
                                      ^
/build/llvm-src-21.1.2/llvm/build/test/tools/llvm-mt/Output/big_merge.test.tmp:2:1: note: possible intended match here
<assembly xmlns="urn:schemas-microsoft-com:asm.v1" xmlns:default="urn:schemas-microsoft-com:asm.v3" xmlns:default1="urn:schemas-microsoft-com:asm.v2" xmlns:default2="urn:schemas-microsoft-com:compatibility.v1" xmlns:default11="http://schemas.microsoft.com/SMI/2005/WindowsSettings" manifestVersion="1.0">
^

Input file: /build/llvm-src-21.1.2/llvm/build/test/tools/llvm-mt/Output/big_merge.test.tmp
Check file: /build/llvm-src-21.1.2/llvm/test/tools/llvm-mt/big_merge.test

-dump-input=help explains the following input dump.

Input was:
<<<<<<
           1: <?xml version="1.0" encoding="UTF-8"?>
next:12'0                                           X error: no match found
           2: <assembly xmlns="urn:schemas-microsoft-com:asm.v1" xmlns:default="urn:schemas-microsoft-com:asm.v3" xmlns:default1="urn:schemas-microsoft-com:asm.v2" xmlns:default2="urn:schemas-microsoft-com:compatibility.v1" xmlns:default11="http://schemas.microsoft.com/SMI/2005/WindowsSettings" manifestVersion="1.0">
next:12'0     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
next:12'1     ?                                                                                                                                                                                                                                                                                                                 possible intended match
           3:  <trustInfo xmlns="urn:schemas-microsoft-com:asm.v3" xmlns:ms_asmv1="urn:schemas-microsoft-com:asm.v1">
next:12'0     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
           4:  <security>
next:12'0     ~~~~~~~~~~~~
           5:  <requestedPrivileges>
next:12'0     ~~~~~~~~~~~~~~~~~~~~~~~
           6:  <requestedExecutionLevel default:level="trust1" access="false"/>
next:12'0     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
           7:  </requestedPrivileges>
next:12'0     ~~~~~~~~~~~~~~~~~~~~~~~~
           .
           .
           .
>>>>>>

--
```
So this is an xml-related failure, but i don't see why exactly it breaks yet.
