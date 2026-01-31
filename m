From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages: iserv-proxy fixes for pkgsCross.ucrt64
Date: Sat, 31 Jan 2026 06:12:30 +0000
Message-ID: <479902.c3827634622@nixpkgs.nixlore.dev>
In-Reply-To: <479902@nixpkgs.nixlore.dev>
References: <479902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479902#issuecomment-3827634622
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the diffs, rebased and added one commit to handle the debug message spam.

Before/after
```
$ ./result-wine/bin/wine64 result/bin/iserv-proxy-interpreter.exe
006c:err:vulkan:vulkan_init_once Wine was built without Vulkan support.
006c:err:winediag:nodrv_CreateWindow Application tried to create a window, but no driver could be loaded.
006c:err:winediag:nodrv_CreateWindow L"The explorer process failed to start."
006c:err:systray:initialize_systray Could not create tray window
00c4:err:wineusb:DriverEntry Failed to initialize Unix library, status 0xc0000135.
00c4:err:ntoskrnl:ZwLoadDriver failed to create driver L"\\Registry\\Machine\\System\\CurrentControlSet\\Services\\wineusb": c0000135
003c:fixme:service:scmdatabase_autostart_services Auto-start service L"wineusb" failed to start: 126
00c4:err:ntoskrnl:ZwLoadDriver failed to create driver L"\\Registry\\Machine\\System\\CurrentControlSet\\Services\\winebth": c00000e5
003c:fixme:service:scmdatabase_autostart_services Auto-start service L"winebth" failed to start: 1359
0024:fixme:ntdll:NtQuerySystemInformation info_class SYSTEM_PERFORMANCE_INFORMATION
usage: iserv-proxy-interpreter.exe /path/to/storage PORT [-v] [--no-load-call]
```
```
$ WINEDEBUG=-all ./result-wine/bin/wine64 result/bin/iserv-proxy-interpreter.exe
usage: iserv-proxy-interpreter.exe /path/to/storage PORT [-v] [--no-load-call]
```
