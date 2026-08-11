From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cftime: migrate to pyproject
Date: Tue, 11 Aug 2026 21:46:26 +0000
Message-ID: <527329.c5259223510@nixpkgs.nixlore.dev>
In-Reply-To: <527329@nixpkgs.nixlore.dev>
References: <527329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527329#issuecomment-5259223510
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diffoscope does not have a lot of difference:
```
--- result-local
+++ result-remote
├── stat {}
│ @@ -1,7 +1,7 @@
│  
│    Size: 67        	Blocks: 8          IO Block: 4096   symbolic link
│  Device: 259,3	Access: (0777/lrwxrwxrwx)  Uid: ( 1000/sigmanificient)   Gid: (  100/   users)
│  
│ -Modify: 2026-08-11 21:44:38.148746647 +0000
│ +Modify: 2026-08-11 21:45:45.433232184 +0000
│   --- result-local/lib
├── +++ result-remote/lib
│ │   --- result-local/lib/python3.14
│ ├── +++ result-remote/lib/python3.14
│ │ │   --- result-local/lib/python3.14/site-packages
│ │ ├── +++ result-remote/lib/python3.14/site-packages
│ │ │ │   --- result-local/lib/python3.14/site-packages/cftime
│ │ │ ├── +++ result-remote/lib/python3.14/site-packages/cftime
│ │ │ │ │   --- result-local/lib/python3.14/site-packages/cftime/__pycache__
│ │ │ │ ├── +++ result-remote/lib/python3.14/site-packages/cftime/__pycache__
│ │ │ │ │ │   --- result-local/lib/python3.14/site-packages/cftime/__pycache__/__init__.cpython-314.opt-1.pyc
│ │ │ │ │ ├── +++ result-remote/lib/python3.14/site-packages/cftime/__pycache__/__init__.cpython-314.opt-1.pyc
│ │ │ │ │ │┄ Format-specific differences are supported for Python .pyc files but no file-specific differences were detected; falling back to a binary diff. file(1) reports: Byte-compiled Python module for CPython 3.14 (magic: 3627), hash-based, check-source flag set, hash: 0x81d8c108ea29edb2
│ │ │ │ │ │ @@ -38,17 +38,17 @@
│ │ │ │ │ │  00000250: 6961 6e63 0100 0000 0100 0000 0000 0000  ianc............
│ │ │ │ │ │  00000260: 0200 0000 0300 0000 f324 0000 0080 0056  .........$.....V
│ │ │ │ │ │  00000270: 005e 0238 8400 0064 0300 001c 0051 0168  .^.8...d.....Q.h
│ │ │ │ │ │  00000280: 0152 015c 0000 0000 0000 0000 002f 0123  .R.\........./.#
│ │ │ │ │ │  00000290: 0029 02e9 0200 0000 da04 6974 656d 2901  .)........item).
│ │ │ │ │ │  000002a0: da03 7374 7229 01da 0666 6f72 6d61 7473  ..str)...formats
│ │ │ │ │ │  000002b0: 0100 0000 22da 732f 6e69 782f 7374 6f72  ....".s/nix/stor
│ │ │ │ │ │ +000002c0: 652f 6962 6968 6b30 6176 6a34 716e 6230  e/ibihk0avj4qnb0
│ │ │ │ │ │ +000002d0: 7666 6b61 797a 6333 3036 3466 3469 3234  vfkayzc3064f4i24
│ │ │ │ │ │ +000002e0: 6436 2d70 7974 686f 6e33 2e31 342d 6366  d6-python3.14-cf
│ │ │ │ │ │ -000002c0: 652f 6371 6c31 3032 3869 377a 6d31 3062  e/cql1028i7zm10b
│ │ │ │ │ │ -000002d0: 7a61 6735 3033 6b71 6b70 3276 6964 7932  zag503kqkp2vidy2
│ │ │ │ │ │ -000002e0: 6937 2d70 7974 686f 6e33 2e31 342d 6366  i7-python3.14-cf
│ │ │ │ │ │  000002f0: 7469 6d65 2d31 2e36 2e35 2f6c 6962 2f70  time-1.6.5/lib/p
│ │ │ │ │ │  00000300: 7974 686f 6e33 2e31 342f 7369 7465 2d70  ython3.14/site-p
│ │ │ │ │ │  00000310: 6163 6b61 6765 732f 6366 7469 6d65 2f5f  ackages/cftime/_
│ │ │ │ │ │  00000320: 5f69 6e69 745f 5f2e 7079 da0c 5f5f 616e  _init__.py..__an
│ │ │ │ │ │  00000330: 6e6f 7461 7465 5f5f 7223 0000 000e 0000  notate__r#......
│ │ │ │ │ │  00000340: 0073 1600 0000 8000 f700 0501 4701 f100  .s..........G...
│ │ │ │ │ │  00000350: 0501 4701 9463 f100 0501 4701 f300 0000  ..G..c....G.....
│ │ │ │ │ │   --- result-local/lib/python3.14/site-packages/cftime/__pycache__/__init__.cpython-314.pyc
│ │ │ │ │ ├── +++ result-remote/lib/python3.14/site-packages/cftime/__pycache__/__init__.cpython-314.pyc
│ │ │ │ │ │┄ Format-specific differences are supported for Python .pyc files but no file-specific differences were detected; falling back to a binary diff. file(1) reports: Byte-compiled Python module for CPython 3.14 (magic: 3627), hash-based, check-source flag set, hash: 0x81d8c108ea29edb2
│ │ │ │ │ │ @@ -38,17 +38,17 @@
│ │ │ │ │ │  00000250: 6961 6e63 0100 0000 0100 0000 0000 0000  ianc............
│ │ │ │ │ │  00000260: 0200 0000 0300 0000 f324 0000 0080 0056  .........$.....V
│ │ │ │ │ │  00000270: 005e 0238 8400 0064 0300 001c 0051 0168  .^.8...d.....Q.h
│ │ │ │ │ │  00000280: 0152 015c 0000 0000 0000 0000 002f 0123  .R.\........./.#
│ │ │ │ │ │  00000290: 0029 02e9 0200 0000 da04 6974 656d 2901  .)........item).
│ │ │ │ │ │  000002a0: da03 7374 7229 01da 0666 6f72 6d61 7473  ..str)...formats
│ │ │ │ │ │  000002b0: 0100 0000 22da 732f 6e69 782f 7374 6f72  ....".s/nix/stor
│ │ │ │ │ │ +000002c0: 652f 6962 6968 6b30 6176 6a34 716e 6230  e/ibihk0avj4qnb0
│ │ │ │ │ │ +000002d0: 7666 6b61 797a 6333 3036 3466 3469 3234  vfkayzc3064f4i24
│ │ │ │ │ │ +000002e0: 6436 2d70 7974 686f 6e33 2e31 342d 6366  d6-python3.14-cf
│ │ │ │ │ │ -000002c0: 652f 6371 6c31 3032 3869 377a 6d31 3062  e/cql1028i7zm10b
│ │ │ │ │ │ -000002d0: 7a61 6735 3033 6b71 6b70 3276 6964 7932  zag503kqkp2vidy2
│ │ │ │ │ │ -000002e0: 6937 2d70 7974 686f 6e33 2e31 342d 6366  i7-python3.14-cf
│ │ │ │ │ │  000002f0: 7469 6d65 2d31 2e36 2e35 2f6c 6962 2f70  time-1.6.5/lib/p
│ │ │ │ │ │  00000300: 7974 686f 6e33 2e31 342f 7369 7465 2d70  ython3.14/site-p
│ │ │ │ │ │  00000310: 6163 6b61 6765 732f 6366 7469 6d65 2f5f  ackages/cftime/_
│ │ │ │ │ │  00000320: 5f69 6e69 745f 5f2e 7079 da0c 5f5f 616e  _init__.py..__an
│ │ │ │ │ │  00000330: 6e6f 7461 7465 5f5f 7223 0000 000e 0000  notate__r#......
│ │ │ │ │ │  00000340: 0073 1600 0000 8000 f700 0501 4701 f100  .s..........G...
│ │ │ │ │ │  00000350: 0501 4701 9463 f100 0501 4701 f300 0000  ..G..c....G.....
│ │ │ │ │ │   --- result-local/lib/python3.14/site-packages/cftime/__pycache__/_strptime.cpython-314.opt-1.pyc
│ │ │ │ │ ├── +++ result-remote/lib/python3.14/site-packages/cftime/__pycache__/_strptime.cpython-314.opt-1.pyc
│ │ │ │ │ │┄ Format-specific differences are supported for Python .pyc files but no file-specific differences were detected; falling back to a binary diff. file(1) reports: Byte-compiled Python module for CPython 3.14 (magic: 3627), hash-based, check-source flag set, hash: 0x76abc2339c603175
│ │ │ │ │ │ @@ -75,17 +75,17 @@
│ │ │ │ │ │  000004a0: 2b2d 5d3f 5c64 5c64 5c64 5c64 29da 0142  +-]?\d\d\d\d)..B
│ │ │ │ │ │  000004b0: 3ae9 0100 0000 4e4e da01 62da 0125 4e29  :.....NN..b..%N)
│ │ │ │ │ │  000004c0: 05da 0573 7570 6572 da08 5f5f 696e 6974  ...super..__init
│ │ │ │ │ │  000004d0: 5f5f da10 5f54 696d 6552 455f 5f73 6571  __.._TimeRE__seq
│ │ │ │ │ │  000004e0: 546f 5245 7206 0000 0072 0700 0000 2903  ToREr....r....).
│ │ │ │ │ │  000004f0: da04 7365 6c66 da04 6261 7365 da09 5f5f  ..self..base..__
│ │ │ │ │ │  00000500: 636c 6173 735f 5f73 0300 0000 2620 80da  class__s....& ..
│ │ │ │ │ │ +00000510: 742f 6e69 782f 7374 6f72 652f 6962 6968  t/nix/store/ibih
│ │ │ │ │ │ +00000520: 6b30 6176 6a34 716e 6230 7666 6b61 797a  k0avj4qnb0vfkayz
│ │ │ │ │ │ +00000530: 6333 3036 3466 3469 3234 6436 2d70 7974  c3064f4i24d6-pyt
│ │ │ │ │ │ -00000510: 742f 6e69 782f 7374 6f72 652f 6371 6c31  t/nix/store/cql1
│ │ │ │ │ │ -00000520: 3032 3869 377a 6d31 3062 7a61 6735 3033  028i7zm10bzag503
│ │ │ │ │ │ -00000530: 6b71 6b70 3276 6964 7932 6937 2d70 7974  kqkp2vidy2i7-pyt
│ │ │ │ │ │  00000540: 686f 6e33 2e31 342d 6366 7469 6d65 2d31  hon3.14-cftime-1
│ │ │ │ │ │  00000550: 2e36 2e35 2f6c 6962 2f70 7974 686f 6e33  .6.5/lib/python3
│ │ │ │ │ │  00000560: 2e31 342f 7369 7465 2d70 6163 6b61 6765  .14/site-package
│ │ │ │ │ │  00000570: 732f 6366 7469 6d65 2f5f 7374 7270 7469  s/cftime/_strpti
│ │ │ │ │ │  00000580: 6d65 2e70 7972 1800 0000 da0f 5469 6d65  me.pyr......Time
│ │ │ │ │ │  00000590: 5245 2e5f 5f69 6e69 745f 5f11 0000 0073  RE.__init__....s
│ │ │ │ │ │  000005a0: 7b00 0000 f880 00f4 0c00 1015 8b77 8804  {............w..
│ │ │ │ │ │   --- result-local/lib/python3.14/site-packages/cftime/__pycache__/_strptime.cpython-314.pyc
│ │ │ │ │ ├── +++ result-remote/lib/python3.14/site-packages/cftime/__pycache__/_strptime.cpython-314.pyc
│ │ │ │ │ │┄ Format-specific differences are supported for Python .pyc files but no file-specific differences were detected; falling back to a binary diff. file(1) reports: Byte-compiled Python module for CPython 3.14 (magic: 3627), hash-based, check-source flag set, hash: 0x76abc2339c603175
│ │ │ │ │ │ @@ -75,17 +75,17 @@
│ │ │ │ │ │  000004a0: 2b2d 5d3f 5c64 5c64 5c64 5c64 29da 0142  +-]?\d\d\d\d)..B
│ │ │ │ │ │  000004b0: 3ae9 0100 0000 4e4e da01 62da 0125 4e29  :.....NN..b..%N)
│ │ │ │ │ │  000004c0: 05da 0573 7570 6572 da08 5f5f 696e 6974  ...super..__init
│ │ │ │ │ │  000004d0: 5f5f da10 5f54 696d 6552 455f 5f73 6571  __.._TimeRE__seq
│ │ │ │ │ │  000004e0: 546f 5245 7206 0000 0072 0700 0000 2903  ToREr....r....).
│ │ │ │ │ │  000004f0: da04 7365 6c66 da04 6261 7365 da09 5f5f  ..self..base..__
│ │ │ │ │ │  00000500: 636c 6173 735f 5f73 0300 0000 2620 80da  class__s....& ..
│ │ │ │ │ │ +00000510: 742f 6e69 782f 7374 6f72 652f 6962 6968  t/nix/store/ibih
│ │ │ │ │ │ +00000520: 6b30 6176 6a34 716e 6230 7666 6b61 797a  k0avj4qnb0vfkayz
│ │ │ │ │ │ +00000530: 6333 3036 3466 3469 3234 6436 2d70 7974  c3064f4i24d6-pyt
│ │ │ │ │ │ -00000510: 742f 6e69 782f 7374 6f72 652f 6371 6c31  t/nix/store/cql1
│ │ │ │ │ │ -00000520: 3032 3869 377a 6d31 3062 7a61 6735 3033  028i7zm10bzag503
│ │ │ │ │ │ -00000530: 6b71 6b70 3276 6964 7932 6937 2d70 7974  kqkp2vidy2i7-pyt
│ │ │ │ │ │  00000540: 686f 6e33 2e31 342d 6366 7469 6d65 2d31  hon3.14-cftime-1
│ │ │ │ │ │  00000550: 2e36 2e35 2f6c 6962 2f70 7974 686f 6e33  .6.5/lib/python3
│ │ │ │ │ │  00000560: 2e31 342f 7369 7465 2d70 6163 6b61 6765  .14/site-package
│ │ │ │ │ │  00000570: 732f 6366 7469 6d65 2f5f 7374 7270 7469  s/cftime/_strpti
│ │ │ │ │ │  00000580: 6d65 2e70 7972 1800 0000 da0f 5469 6d65  me.pyr......Time
│ │ │ │ │ │  00000590: 5245 2e5f 5f69 6e69 745f 5f11 0000 0073  RE.__init__....s
│ │ │ │ │ │  000005a0: 7b00 0000 f880 00f4 0c00 1015 8b77 8804  {............w..
│ │ │ │   --- result-local/lib/python3.14/site-packages/cftime-1.6.5.dist-info
│ │ │ ├── +++ result-remote/lib/python3.14/site-packages/cftime-1.6.5.dist-info
│ │ │ │ │   --- result-local/lib/python3.14/site-packages/cftime-1.6.5.dist-info/RECORD
│ │ │ │ ├── +++ result-remote/lib/python3.14/site-packages/cftime-1.6.5.dist-info/RECORD
│ │ │ │ │ @@ -1,10 +1,10 @@
│ │ │ │ │  cftime-1.6.5.dist-info/METADATA,sha256=eKdk30tg44BWCf37vDylDLnctz2Gb__0Pv8uvV2oOKY,8687
│ │ │ │ │  cftime-1.6.5.dist-info/RECORD,,
│ │ │ │ │  cftime-1.6.5.dist-info/WHEEL,sha256=sKJkxx9kzGnS2AMgqhPd2mLAXHg9xh02rMSdVE3hE9A,104
│ │ │ │ │  cftime-1.6.5.dist-info/licenses/LICENSE,sha256=f90MJkfentWqVJwhxGd4N0hneTwvh0SXtUgN8ix3eP8,1056
│ │ │ │ │  cftime-1.6.5.dist-info/top_level.txt,sha256=0_PQDtWlaAdyF2-0rK92qkVomI0z4gHS5CD3RmiNqJc,7
│ │ │ │ │  cftime/__init__.py,sha256=ewCFzyYih3z9yddAiZoWD1LI1ifcZBiJ2ZrlYxdR56o,854
│ │ │ │ │  cftime/_cftime.c,sha256=ddLarO09R4bYOWEgwICmNj_P-cPRfxl3YHqL-FKd3UI,2334558
│ │ │ │ │ -cftime/_cftime.cpython-314-x86_64-linux-gnu.so,sha256=FkrbFvfQJ7plFwgoxSWK38N4ccbLHNvMEfs7oh22We4,3399664
│ │ │ │ │ +cftime/_cftime.cpython-314-x86_64-linux-gnu.so,sha256=w0v2z5F5ttkVPA4R20izJGsIHADYf4MMSo_nH6givEw,3399664
│ │ │ │ │  cftime/_cftime.pyx,sha256=QuGiE4J55qvwwhamgjkoCPffHxALE-xo7dxoTDp0kOk,93750
│ │ │ │ │  cftime/_strptime.py,sha256=pucOBtT1VtkipSUZy5EPtsiN4_37ht-58ITnLH77Hqg,6837
```
