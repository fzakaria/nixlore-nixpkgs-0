From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mpv-unwrapped versionCheckHook fails (darwin)
Date: Wed, 17 Dec 2025 22:30:42 +0000
Message-ID: <471058.c3667456693@nixpkgs.nixlore.dev>
In-Reply-To: <471058@nixpkgs.nixlore.dev>
References: <471058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471058#issuecomment-3667456693
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like codesign itself may be crashing, I see a crash log for `codesign` in `Console.app` that refers to `org.nixos.nix-daemon` and correlates with my attempts to build mpv.
```
-------------------------------------
Translated Report (Full Report Below)
-------------------------------------
Process:             codesign [9102]
Path:                /Volumes/VOLUME/*/codesign
Identifier:          codesign
Version:             ???
Code Type:           ARM-64 (Native)
Role:                Unspecified
Parent Process:      python3 [9086]
Coalition:           org.nixos.nix-daemon [617]
Responsible Process: nix [836]
User ID:             351

Date/Time:           2025-12-17 15:22:22.8863 -0700
Launch Time:         2025-12-17 15:22:22.8830 -0700
Hardware Model:      Mac16,6
OS Version:          macOS 26.2 (25C56)
Release Type:        User

Crash Reporter Key:  23A5B15E-A987-6883-532A-0F122DF59DA6
Incident Identifier: ACD30A00-F630-49DD-A96E-31300EA692B6

Sleep/Wake UUID:       23AC39AB-B71C-4D98-86AD-9362B5269D9D

Time Awake Since Boot: 190000 seconds
Time Since Wake:       29234 seconds

System Integrity Protection: enabled

Triggered by Thread: 0, Dispatch Queue: com.apple.main-thread

Exception Type:    EXC_CRASH (SIGABRT)
Exception Codes:   0x0000000000000000, 0x0000000000000000

Termination Reason:  Namespace SIGNAL, Code 6, Abort trap: 6
Terminating Process: codesign [9102]


Application Specific Information:
abort() called


Thread 0 Crashed::  Dispatch queue: com.apple.main-thread
0   libsystem_kernel.dylib        	       0x18c3435b0 __pthread_kill + 8
1   libsystem_pthread.dylib       	       0x18c37d888 pthread_kill + 296
2   libsystem_c.dylib             	       0x18c282850 abort + 124
3   libc++abi.dylib               	       0x18c331858 __abort_message + 132
4   libc++abi.dylib               	       0x18c3204bc demangling_terminate_handler() + 280
5   libobjc.A.dylib               	       0x18bf4c424 _objc_terminate() + 172
6   libc++abi.dylib               	       0x18c330c2c std::__terminate(void (*)()) + 16
7   libc++abi.dylib               	       0x18c334394 __cxxabiv1::failed_throw(__cxxabiv1::__cxa_exception*) + 88
8   libc++abi.dylib               	       0x18c33433c __cxa_throw + 92
9   codesign                      	       0x1021fe594 SigTool::MachOList::MachOList(std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> const&) + 1600
10  codesign                      	       0x10220289c SigTool::Commands::codesign(SigTool::Commands::CodesignOptions const&, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> const&) + 512
11  codesign                      	       0x1021d077c main + 1404
12  dyld                          	       0x18bfb5d54 start + 7184


Thread 0 crashed with ARM Thread State (64-bit):
    x0: 0x0000000000000000   x1: 0x0000000000000000   x2: 0x0000000000000000   x3: 0x0000000000000000
    x4: 0x000000018c335fd8   x5: 0x000000016dc29c80   x6: 0x000000000000006e   x7: 0x0000000000000005
    x8: 0x7ee2db4b822a3f40   x9: 0x7ee2db4a7b03d300  x10: 0x0000000000000002  x11: 0x0000010000000000
   x12: 0x00000000fffffffd  x13: 0x0000000000000000  x14: 0x0000000000000000  x15: 0x0000000000000000
   x16: 0x0000000000000148  x17: 0x00000001fa85c990  x18: 0x0000000000000000  x19: 0x0000000000000006
   x20: 0x0000000000000103  x21: 0x00000001f929ed20  x22: 0x00000001fa8a4990  x23: 0x00000001fa8a49d0
   x24: 0x000000016dc29ff8  x25: 0x00000001fa8a49e0  x26: 0x000000016dc29dc0  x27: 0x0000000000000021
   x28: 0x0000000103077710   fp: 0x000000016dc29bf0   lr: 0x000000018c37d888
    sp: 0x000000016dc29bd0   pc: 0x000000018c3435b0 cpsr: 0x40000000
   far: 0x0000000000000000  esr: 0x56000080 (Syscall)

Binary Images:
       0x1021cc000 -        0x10220bfff codesign (*) <b281ea14-e316-30e0-8654-515163e695ba> /Volumes/VOLUME/*/codesign
       0x102338000 -        0x1023effff libssl.3.dylib (*) <3a69d079-cac8-3427-b896-22c2740ec8cd> /Volumes/VOLUME/*/libssl.3.dylib
       0x102b4c000 -        0x102f07fff libcrypto.3.dylib (*) <e15faceb-1cf1-3ef4-b821-4c1a36507749> /Volumes/VOLUME/*/libcrypto.3.dylib
       0x18c33a000 -        0x18c37649f libsystem_kernel.dylib (*) <548c45c8-9733-3f0d-8ef4-c06df1df2ad0> /usr/lib/system/libsystem_kernel.dylib
       0x18c377000 -        0x18c383abb libsystem_pthread.dylib (*) <527c4ba0-91a5-378b-b3e2-d38269ca5a66> /usr/lib/system/libsystem_pthread.dylib
       0x18c209000 -        0x18c28b047 libsystem_c.dylib (*) <fb5569a9-cb26-36c2-aa05-e99243692b60> /usr/lib/system/libsystem_c.dylib
       0x18c31f000 -        0x18c33992f libc++abi.dylib (*) <51c9fb66-83aa-3c40-a806-99bc96bafd7f> /usr/lib/libc++abi.dylib
       0x18bf28000 -        0x18bf7b48b libobjc.A.dylib (*) <1e0a4b36-0701-3482-aa51-000f0ecc7506> /usr/lib/libobjc.A.dylib
       0x18bfad000 -        0x18c04bfc3 dyld (*) <0975afba-c46b-364c-bd84-a75daa9e455a> /usr/lib/dyld
               0x0 - 0xffffffffffffffff ??? (*) <00000000-0000-0000-0000-000000000000> ???

External Modification Summary:
  Calls made by other processes targeting this process:
    task_for_pid: 0
    thread_create: 0
    thread_set_state: 0
  Calls made by this process:
    task_for_pid: 0
    thread_create: 0
    thread_set_state: 0
  Calls made by all processes on this machine:
    task_for_pid: 3
    thread_create: 0
    thread_set_state: 298

VM Region Summary:
ReadOnly portion of Libraries: Total=601.3M resident=0K(0%) swapped_out_or_unallocated=601.3M(100%)
Writable regions: Total=81.1M written=192K(0%) resident=192K(0%) swapped_out=0K(0%) unallocated=80.9M(100%)

                                VIRTUAL   REGION 
REGION TYPE                        SIZE    COUNT (non-coalesced) 
===========                     =======  ======= 
Kernel Alloc Once                   32K        1 
MALLOC                            72.9M        9 
MALLOC guard page                 4112K        4 
STACK GUARD                       56.0M        1 
Stack                             8176K        1 
__AUTH                              35K       13 
__AUTH_CONST                       202K       44 
__DATA                             203K       36 
__DATA_CONST                       653K       45 
__DATA_DIRTY                       152K       36 
__LINKEDIT                       590.7M        4 
__OBJC_RO                         78.4M        1 
__OBJC_RW                         2570K        1 
__TEXT                            10.6M       48 
__TPRO_CONST                       128K        2 
page table in kernel               192K        1 
shared memory                       32K        1 
===========                     =======  ======= 
TOTAL                            824.7M      248 


-----------
Full Report
-----------

{"app_name":"codesign","timestamp":"2025-12-17 15:22:22.00 -0700","app_version":"","slice_uuid":"b281ea14-e316-30e0-8654-515163e695ba","build_version":"","platform":1,"share_with_app_devs":0,"is_first_party":1,"bug_type":"309","os_version":"macOS 26.2 (25C56)","roots_installed":0,"incident_id":"ACD30A00-F630-49DD-A96E-31300EA692B6","name":"codesign"}
{
  "uptime" : 190000,
  "procRole" : "Unspecified",
  "version" : 2,
  "userID" : 351,
  "deployVersion" : 210,
  "modelCode" : "Mac16,6",
  "coalitionID" : 617,
  "osVersion" : {
    "train" : "macOS 26.2",
    "build" : "25C56",
    "releaseType" : "User"
  },
  "captureTime" : "2025-12-17 15:22:22.8863 -0700",
  "codeSigningMonitor" : 2,
  "incident" : "ACD30A00-F630-49DD-A96E-31300EA692B6",
  "pid" : 9102,
  "translated" : false,
  "cpuType" : "ARM-64",
  "procLaunch" : "2025-12-17 15:22:22.8830 -0700",
  "procStartAbsTime" : 4725537057903,
  "procExitAbsTime" : 4725537131416,
  "procName" : "codesign",
  "procPath" : "\/Volumes\/VOLUME\/*\/codesign",
  "parentProc" : "python3",
  "parentPid" : 9086,
  "coalitionName" : "org.nixos.nix-daemon",
  "crashReporterKey" : "23A5B15E-A987-6883-532A-0F122DF59DA6",
  "appleIntelligenceStatus" : {"state":"available"},
  "developerMode" : 1,
  "responsiblePid" : 836,
  "responsibleProc" : "nix",
  "codeSigningID" : "codesign",
  "codeSigningTeamID" : "",
  "codeSigningFlags" : 570556929,
  "codeSigningValidationCategory" : 10,
  "codeSigningTrustLevel" : 4294967295,
  "codeSigningAuxiliaryInfo" : 0,
  "instructionByteStream" : {"beforePC":"fyMD1f17v6n9AwCRFOD\/l78DAJH9e8Go\/w9f1sADX9YQKYDSARAA1A==","atPC":"AwEAVH8jA9X9e7+p\/QMAkQng\/5e\/AwCR\/XvBqP8PX9bAA1\/WcAqA0g=="},
  "bootSessionUUID" : "59803365-43DD-4BFB-9235-38EE4C723631",
  "wakeTime" : 29234,
  "sleepWakeUUID" : "23AC39AB-B71C-4D98-86AD-9362B5269D9D",
  "sip" : "enabled",
  "exception" : {"codes":"0x0000000000000000, 0x0000000000000000","rawCodes":[0,0],"type":"EXC_CRASH","signal":"SIGABRT"},
  "termination" : {"flags":0,"code":6,"namespace":"SIGNAL","indicator":"Abort trap: 6","byProc":"codesign","byPid":9102},
  "asi" : {"libsystem_c.dylib":["abort() called"]},
  "extMods" : {"caller":{"thread_create":0,"thread_set_state":0,"task_for_pid":0},"system":{"thread_create":0,"thread_set_state":298,"task_for_pid":3},"targeted":{"thread_create":0,"thread_set_state":0,"task_for_pid":0},"warnings":0},
  "faultingThread" : 0,
  "threads" : [{"triggered":true,"id":4290914,"threadState":{"x":[{"value":0},{"value":0},{"value":0},{"value":0},{"value":6647144408},{"value":6136437888},{"value":110},{"value":5},{"value":9143111310868365120},{"value":9143111306453439232},{"value":2},{"value":1099511627776},{"value":4294967293},{"value":0},{"value":0},{"value":0},{"value":328},{"value":8498039184},{"value":0},{"value":6},{"value":259},{"value":8475241760,"symbolLocation":224,"symbol":"_main_thread"},{"value":8498334096,"symbolLocation":0,"symbol":"vtable for std::__1::basic_ifstream<char, std::__1::char_traits<char>>"},{"value":8498334160,"symbolLocation":64,"symbol":"vtable for std::__1::basic_ifstream<char, std::__1::char_traits<char>>"},{"value":6136438776},{"value":8498334176,"symbolLocation":0,"symbol":"VTT for std::__1::basic_ifstream<char, std::__1::char_traits<char>>"},{"value":6136438208},{"value":33},{"value":4345788176}],"flavor":"ARM_THREAD_STATE64","lr":{"value":6647437448},"cpsr":{"value":1073741824},"fp":{"value":6136437744},"sp":{"value":6136437712},"esr":{"value":1442840704,"description":"(Syscall)"},"pc":{"value":6647199152,"matchesCrashFrame":1},"far":{"value":0}},"queue":"com.apple.main-thread","frames":[{"imageOffset":38320,"symbol":"__pthread_kill","symbolLocation":8,"imageIndex":3},{"imageOffset":26760,"symbol":"pthread_kill","symbolLocation":296,"imageIndex":4},{"imageOffset":497744,"symbol":"abort","symbolLocation":124,"imageIndex":5},{"imageOffset":75864,"symbol":"__abort_message","symbolLocation":132,"imageIndex":6},{"imageOffset":5308,"symbol":"demangling_terminate_handler()","symbolLocation":280,"imageIndex":6},{"imageOffset":148516,"symbol":"_objc_terminate()","symbolLocation":172,"imageIndex":7},{"imageOffset":72748,"symbol":"std::__terminate(void (*)())","symbolLocation":16,"imageIndex":6},{"imageOffset":86932,"symbol":"__cxxabiv1::failed_throw(__cxxabiv1::__cxa_exception*)","symbolLocation":88,"imageIndex":6},{"imageOffset":86844,"symbol":"__cxa_throw","symbolLocation":92,"imageIndex":6},{"imageOffset":206228,"symbol":"SigTool::MachOList::MachOList(std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> const&)","symbolLocation":1600,"imageIndex":0},{"imageOffset":223388,"symbol":"SigTool::Commands::codesign(SigTool::Commands::CodesignOptions const&, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>> const&)","symbolLocation":512,"imageIndex":0},{"imageOffset":18300,"symbol":"main","symbolLocation":1404,"imageIndex":0},{"imageOffset":36180,"symbol":"start","symbolLocation":7184,"imageIndex":8}]}],
  "usedImages" : [
  {
    "source" : "P",
    "arch" : "arm64",
    "base" : 4330405888,
    "size" : 262144,
    "uuid" : "b281ea14-e316-30e0-8654-515163e695ba",
    "path" : "\/Volumes\/VOLUME\/*\/codesign",
    "name" : "codesign"
  },
  {
    "source" : "P",
    "arch" : "arm64",
    "base" : 4331896832,
    "size" : 753664,
    "uuid" : "3a69d079-cac8-3427-b896-22c2740ec8cd",
    "path" : "\/Volumes\/VOLUME\/*\/libssl.3.dylib",
    "name" : "libssl.3.dylib"
  },
  {
    "source" : "P",
    "arch" : "arm64",
    "base" : 4340367360,
    "size" : 3915776,
    "uuid" : "e15faceb-1cf1-3ef4-b821-4c1a36507749",
    "path" : "\/Volumes\/VOLUME\/*\/libcrypto.3.dylib",
    "name" : "libcrypto.3.dylib"
  },
  {
    "source" : "P",
    "arch" : "arm64e",
    "base" : 6647160832,
    "size" : 246944,
    "uuid" : "548c45c8-9733-3f0d-8ef4-c06df1df2ad0",
    "path" : "\/usr\/lib\/system\/libsystem_kernel.dylib",
    "name" : "libsystem_kernel.dylib"
  },
  {
    "source" : "P",
    "arch" : "arm64e",
    "base" : 6647410688,
    "size" : 51900,
    "uuid" : "527c4ba0-91a5-378b-b3e2-d38269ca5a66",
    "path" : "\/usr\/lib\/system\/libsystem_pthread.dylib",
    "name" : "libsystem_pthread.dylib"
  },
  {
    "source" : "P",
    "arch" : "arm64e",
    "base" : 6645911552,
    "size" : 532552,
    "uuid" : "fb5569a9-cb26-36c2-aa05-e99243692b60",
    "path" : "\/usr\/lib\/system\/libsystem_c.dylib",
    "name" : "libsystem_c.dylib"
  },
  {
    "source" : "P",
    "arch" : "arm64e",
    "base" : 6647050240,
    "size" : 108848,
    "uuid" : "51c9fb66-83aa-3c40-a806-99bc96bafd7f",
    "path" : "\/usr\/lib\/libc++abi.dylib",
    "name" : "libc++abi.dylib"
  },
  {
    "source" : "P",
    "arch" : "arm64e",
    "base" : 6642892800,
    "size" : 341132,
    "uuid" : "1e0a4b36-0701-3482-aa51-000f0ecc7506",
    "path" : "\/usr\/lib\/libobjc.A.dylib",
    "name" : "libobjc.A.dylib"
  },
  {
    "source" : "P",
    "arch" : "arm64e",
    "base" : 6643437568,
    "size" : 651204,
    "uuid" : "0975afba-c46b-364c-bd84-a75daa9e455a",
    "path" : "\/usr\/lib\/dyld",
    "name" : "dyld"
  },
  {
    "size" : 0,
    "source" : "A",
    "base" : 0,
    "uuid" : "00000000-0000-0000-0000-000000000000"
  }
],
  "sharedCache" : {
  "base" : 6642352128,
  "size" : 5653544960,
  "uuid" : "acb998b6-263c-3634-b0a8-ae8270a116c2"
},
  "vmSummary" : "ReadOnly portion of Libraries: Total=601.3M resident=0K(0%) swapped_out_or_unallocated=601.3M(100%)\nWritable regions: Total=81.1M written=192K(0%) resident=192K(0%) swapped_out=0K(0%) unallocated=80.9M(100%)\n\n                                VIRTUAL   REGION \nREGION TYPE                        SIZE    COUNT (non-coalesced) \n===========                     =======  ======= \nKernel Alloc Once                   32K        1 \nMALLOC                            72.9M        9 \nMALLOC guard page                 4112K        4 \nSTACK GUARD                       56.0M        1 \nStack                             8176K        1 \n__AUTH                              35K       13 \n__AUTH_CONST                       202K       44 \n__DATA                             203K       36 \n__DATA_CONST                       653K       45 \n__DATA_DIRTY                       152K       36 \n__LINKEDIT                       590.7M        4 \n__OBJC_RO                         78.4M        1 \n__OBJC_RW                         2570K        1 \n__TEXT                            10.6M       48 \n__TPRO_CONST                       128K        2 \npage table in kernel               192K        1 \nshared memory                       32K        1 \n===========                     =======  ======= \nTOTAL                            824.7M      248 \n",
  "legacyInfo" : {
  "threadTriggered" : {
    "queue" : "com.apple.main-thread"
  }
},
  "logWritingSignature" : "c09972a0e5e9bbb5125fce83cfb69b7132890d20",
  "bug_type" : "309",
  "roots_installed" : 0,
  "trmStatus" : 1
}
```
