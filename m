From: "lykaz" <lykaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rapidraw: 1.5.0 -> 1.5.1
Date: Sat, 14 Mar 2026 23:30:17 +0000
Message-ID: <498577.c4061675303@nixpkgs.nixlore.dev>
In-Reply-To: <498577@nixpkgs.nixlore.dev>
References: <498577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498577#issuecomment-4061675303
X-GitHub-Login: lykaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey!

I also checked the pull request out and built it on my machine (M4 15.5) for `aarch64-darwin `.  It  builds fine but i think there might be a packaging error. As far as I can see there is a library missing due to a path being not set correctly.
```
Exception Type:        EXC_CRASH (SIGABRT)
Exception Codes:       0x0000000000000000, 0x0000000000000000

Termination Reason:    Namespace DYLD, Code 1 Library missing
Library not loaded: @rpath/libonnxruntime.1.23.2.dylib
Referenced from: <856784D5-BF54-33F8-A4CB-E386B4FD9DBA> /Volumes/VOLUME/*/RapidRAW.app/Contents/MacOS/rapidraw
Reason: no LC_RPATH's found
(terminated at launch; ignore backtrace)
```
For completeness the whole log again. I would appreciate if someone could have a look at it. Many thanks!
```
-------------------------------------
Translated Report (Full Report Below)
-------------------------------------

Process:               rapidraw [54827]
Path:                  /Volumes/VOLUME/*/RapidRAW.app/Contents/MacOS/rapidraw
Identifier:            io.github.CyberTimon.RapidRAW
Version:               1.5.1 (1.5.1)
Code Type:             ARM-64 (Native)
Parent Process:        launchd [1]
User ID:               501

Date/Time:             2026-03-15 00:25:43.9115 +0100
OS Version:            macOS 15.5 (24F74)
Report Version:        12
Anonymous UUID:        127A47FF-E5F6-AA00-F422-422D6640DF4F

Sleep/Wake UUID:       B8BB0609-F721-4932-A5DF-6B60BCE59332

Time Awake Since Boot: 2100000 seconds
Time Since Wake:       3364 seconds

System Integrity Protection: enabled

Dyld Error Message:
  1

Crashed Thread:        0

Exception Type:        EXC_CRASH (SIGABRT)
Exception Codes:       0x0000000000000000, 0x0000000000000000

Termination Reason:    Namespace DYLD, Code 1 Library missing
Library not loaded: @rpath/libonnxruntime.1.23.2.dylib
Referenced from: <856784D5-BF54-33F8-A4CB-E386B4FD9DBA> /Volumes/VOLUME/*/RapidRAW.app/Contents/MacOS/rapidraw
Reason: no LC_RPATH's found
(terminated at launch; ignore backtrace)


Thread 0 crashed with ARM Thread State (64-bit):
    x0: 0x0000000000000006   x1: 0x0000000000000001   x2: 0x000000016ae1db80   x3: 0x00000000000000a4
    x4: 0x000000016ae1d780   x5: 0x0000000000000000   x6: 0x0000000000000000   x7: 0x0000000000000000
    x8: 0x0000000000000020   x9: 0xba258cdf31fd00e0  x10: 0x0000000000001fb0  x11: 0x0000000000020000
   x12: 0x000000000001ae20  x13: 0x000000000001ae10  x14: 0x0000000000000001  x15: 0x000000000000006e
   x16: 0x0000000000000209  x17: 0xcadd00016ae1d458  x18: 0x0000000000000000  x19: 0x0000000000000000
   x20: 0x000000016ae1d780  x21: 0x00000000000000a4  x22: 0x000000016ae1db80  x23: 0x0000000000000001
   x24: 0x0000000000000006  x25: 0x000000019e10c000  x26: 0x000000001f070004  x27: 0x0000000000000000
   x28: 0x000000016ae1e600   fp: 0x000000016ae1d750   lr: 0x000000019e194648
    sp: 0x000000016ae1d710   pc: 0x000000019e182620 cpsr: 0x80000000
   far: 0x0000000000000000  esr: 0x56000080  Address size fault

Binary Images:
       0x104fe0000 -        0x106f1bfff io.github.CyberTimon.RapidRAW (1.5.1) <856784d5-bf54-33f8-a4cb-e386b4fd9dba> /Volumes/VOLUME/*/RapidRAW.app/Contents/MacOS/rapidraw
       0x19e10c000 -        0x19e1a74cf dyld (*) <9cf0401a-a938-389e-a77d-9e9608076ccf> /usr/lib/dyld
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
    task_for_pid: 92
    thread_create: 0
    thread_set_state: 4012

VM Region Summary:
ReadOnly portion of Libraries: Total=650.8M resident=0K(0%) swapped_out_or_unallocated=650.8M(100%)
Writable regions: Total=8336K written=96K(1%) resident=96K(1%) swapped_out=0K(0%) unallocated=8240K(99%)

                                VIRTUAL   REGION 
REGION TYPE                        SIZE    COUNT (non-coalesced) 
===========                     =======  ======= 
STACK GUARD                       56.0M        1 
Stack                             8176K        1 
VM_ALLOCATE                         16K        1 
__DATA                             107K        3 
__DATA_CONST                       814K        2 
__DATA_DIRTY                         7K        1 
__LINKEDIT                       619.0M        2 
__TEXT                            31.8M        2 
__TPRO_CONST                       128K        1 
page table in kernel                96K        1 
===========                     =======  ======= 
TOTAL                            716.0M       15 



-----------
Full Report
-----------

{"app_name":"rapidraw","timestamp":"2026-03-15 00:25:43.00 +0100","app_version":"1.5.1","slice_uuid":"856784d5-bf54-33f8-a4cb-e386b4fd9dba","build_version":"1.5.1","platform":1,"bundleID":"io.github.CyberTimon.RapidRAW","share_with_app_devs":0,"is_first_party":0,"bug_type":"309","os_version":"macOS 15.5 (24F74)","roots_installed":0,"name":"rapidraw","incident_id":"40EA6B38-8832-419C-B305-C52720C6D7B0"}
{
  "uptime" : 2100000,
  "procRole" : "Default",
  "version" : 2,
  "userID" : 501,
  "deployVersion" : 210,
  "modelCode" : "Mac16,12",
  "coalitionID" : 324599,
  "osVersion" : {
    "train" : "macOS 15.5",
    "build" : "24F74",
    "releaseType" : "User"
  },
  "captureTime" : "2026-03-15 00:25:43.9115 +0100",
  "codeSigningMonitor" : 2,
  "incident" : "40EA6B38-8832-419C-B305-C52720C6D7B0",
  "pid" : 54827,
  "translated" : false,
  "cpuType" : "ARM-64",
  "roots_installed" : 0,
  "bug_type" : "309",
  "procLaunch" : "2026-03-15 00:25:43.8855 +0100",
  "procStartAbsTime" : 50976636497270,
  "procExitAbsTime" : 50976637084808,
  "procName" : "rapidraw",
  "procPath" : "\/Volumes\/VOLUME\/*\/RapidRAW.app\/Contents\/MacOS\/rapidraw",
  "bundleInfo" : {"CFBundleShortVersionString":"1.5.1","CFBundleVersion":"1.5.1","CFBundleIdentifier":"io.github.CyberTimon.RapidRAW"},
  "storeInfo" : {"deviceIdentifierForVendor":"DC8A8325-E550-58C3-95E2-AF2325DCAEED","thirdParty":true},
  "parentProc" : "launchd",
  "parentPid" : 1,
  "coalitionName" : "io.github.CyberTimon.RapidRAW",
  "crashReporterKey" : "127A47FF-E5F6-AA00-F422-422D6640DF4F",
  "appleIntelligenceStatus" : {"reasons":["notOptedIn","assetIsNotReady","siriAssetIsNotReady"],"state":"unavailable"},
  "codeSigningID" : "rapidraw",
  "codeSigningTeamID" : "",
  "codeSigningFlags" : 570556929,
  "codeSigningValidationCategory" : 10,
  "codeSigningTrustLevel" : 4294967295,
  "codeSigningAuxiliaryInfo" : 0,
  "instructionByteStream" : {"beforePC":"eAAAALwAAAAoAQAAcAAAAAABAABoAAAAGAEAADgBAAAwQYDSARAA1A==","atPC":"AwEAVH8jA9X9e7+p\/QMAkc0x\/pe\/AwCR\/XvBqP8PX9bAA1\/WEC2A0g=="},
  "bootSessionUUID" : "8B91865C-23FB-43E6-912B-136C31A99B63",
  "wakeTime" : 3364,
  "fatalDyldError" : 1,
  "sleepWakeUUID" : "B8BB0609-F721-4932-A5DF-6B60BCE59332",
  "sip" : "enabled",
  "exception" : {"codes":"0x0000000000000000, 0x0000000000000000","rawCodes":[0,0],"type":"EXC_CRASH","signal":"SIGABRT"},
  "termination" : {"code":1,"flags":518,"namespace":"DYLD","indicator":"Library missing","details":["(terminated at launch; ignore backtrace)"],"reasons":["Library not loaded: @rpath\/libonnxruntime.1.23.2.dylib","Referenced from: <856784D5-BF54-33F8-A4CB-E386B4FD9DBA> \/Volumes\/VOLUME\/*\/RapidRAW.app\/Contents\/MacOS\/rapidraw","Reason: no LC_RPATH's found"]},
  "extMods" : {"caller":{"thread_create":0,"thread_set_state":0,"task_for_pid":0},"system":{"thread_create":0,"thread_set_state":4012,"task_for_pid":92},"targeted":{"thread_create":0,"thread_set_state":0,"task_for_pid":0},"warnings":0},
  "faultingThread" : 0,
  "threads" : [{"triggered":true,"id":109334571,"threadState":{"x":[{"value":6},{"value":1},{"value":6088153984},{"value":164},{"value":6088152960},{"value":0},{"value":0},{"value":0},{"value":32},{"value":13413281955437150432},{"value":8112},{"value":131072},{"value":110112},{"value":110096},{"value":1},{"value":110},{"value":521},{"value":14617839971602650200},{"value":0},{"value":0},{"value":6088152960},{"value":164},{"value":6088153984},{"value":1},{"value":6},{"value":6946865152},{"value":520552452},{"value":0},{"value":6088156672}],"flavor":"ARM_THREAD_STATE64","lr":{"value":6947423816},"cpsr":{"value":2147483648},"fp":{"value":6088152912},"sp":{"value":6088152848},"esr":{"value":1442840704,"description":" Address size fault"},"pc":{"value":6947350048,"matchesCrashFrame":1},"far":{"value":0}},"frames":[{"imageOffset":484896,"symbol":"__abort_with_payload","symbolLocation":8,"imageIndex":1},{"imageOffset":558664,"symbol":"abort_with_payload_wrapper_internal","symbolLocation":104,"imageIndex":1},{"imageOffset":558716,"symbol":"abort_with_payload","symbolLocation":16,"imageIndex":1},{"imageOffset":48188,"symbol":"dyld4::halt(char const*, dyld4::StructuredError const*)","symbolLocation":312,"imageIndex":1},{"imageOffset":32984,"symbol":"dyld4::prepare(dyld4::APIs&, mach_o::Header const*)","symbolLocation":3820,"imageIndex":1},{"imageOffset":29144,"symbol":"dyld4::start(dyld4::KernelArgs*, void*, void*)::$_0::operator()() const","symbolLocation":236,"imageIndex":1},{"imageOffset":27468,"symbol":"start","symbolLocation":6000,"imageIndex":1}]}],
  "usedImages" : [
  {
    "source" : "P",
    "arch" : "arm64",
    "base" : 4378722304,
    "CFBundleShortVersionString" : "1.5.1",
    "CFBundleIdentifier" : "io.github.CyberTimon.RapidRAW",
    "size" : 32751616,
    "uuid" : "856784d5-bf54-33f8-a4cb-e386b4fd9dba",
    "path" : "\/Volumes\/VOLUME\/*\/RapidRAW.app\/Contents\/MacOS\/rapidraw",
    "name" : "rapidraw",
    "CFBundleVersion" : "1.5.1"
  },
  {
    "source" : "P",
    "arch" : "arm64e",
    "base" : 6946865152,
    "size" : 636112,
    "uuid" : "9cf0401a-a938-389e-a77d-9e9608076ccf",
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
  "base" : 6946029568,
  "size" : 5047205888,
  "uuid" : "d7397d7f-8df9-3920-81a7-c0a144be9c51"
},
  "vmSummary" : "ReadOnly portion of Libraries: Total=650.8M resident=0K(0%) swapped_out_or_unallocated=650.8M(100%)\nWritable regions: Total=8336K written=96K(1%) resident=96K(1%) swapped_out=0K(0%) unallocated=8240K(99%)\n\n                                VIRTUAL   REGION \nREGION TYPE                        SIZE    COUNT (non-coalesced) \n===========                     =======  ======= \nSTACK GUARD                       56.0M        1 \nStack                             8176K        1 \nVM_ALLOCATE                         16K        1 \n__DATA                             107K        3 \n__DATA_CONST                       814K        2 \n__DATA_DIRTY                         7K        1 \n__LINKEDIT                       619.0M        2 \n__TEXT                            31.8M        2 \n__TPRO_CONST                       128K        1 \npage table in kernel                96K        1 \n===========                     =======  ======= \nTOTAL                            716.0M       15 \n",
  "legacyInfo" : {
  "threadTriggered" : {

  }
},
  "logWritingSignature" : "4ab5b56f4cc09a7560875891176e4b85277eda80",
  "trialInfo" : {
  "rollouts" : [
    {
      "rolloutId" : "64c17a9925d75a7281053d4c",
      "factorPackIds" : {
        "SIRI_AUDIO_DISABLE_MEDIA_ENTITY_SYNC" : "64d29746ad29a465b3bbeace"
      },
      "deploymentId" : 240000002
    },
    {
      "rolloutId" : "61675b89201f677a9a4cbd65",
      "factorPackIds" : {
        "HEALTH_FEATURE_AVAILABILITY" : "65a855f5f087695cfac03d1f"
      },
      "deploymentId" : 240000256
    }
  ],
  "experiments" : [

  ]
}
}

Model: Mac16,12, BootROM 11881.121.1, proc 10:4:6 processors, 24 GB, SMC 
Graphics: Apple M4, Apple M4, Built-In
Display: Color LCD, 2560 x 1664 Retina, Main, MirrorOff, Online
Memory Module: LPDDR5, Micron
AirPort: spairport_wireless_card_type_wifi (0x14E4, 0x4388), wl0: Mar 22 2025 02:17:00 version 23.40.30.0.41.51.180 FWID 01-989cd4a9
IO80211_driverkit-1475.39 "IO80211_driverkit-1475.39" Apr 18 2025 20:10:40
AirPort: 
Bluetooth: Version (null), 0 services, 0 devices, 0 incoming serial ports
Network Service: Wi-Fi, AirPort, en0
USB Device: USB31Bus
USB Device: USB31Bus
Thunderbolt Bus: MacBook Air, Apple Inc.
Thunderbolt Bus: MacBook Air, Apple Inc.
```
