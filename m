From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: fix MinGW atomic runtime bootstrap
Date: Fri, 14 Aug 2026 00:27:25 +0000
Message-ID: <539430.c5287942427@nixpkgs.nixlore.dev>
In-Reply-To: <539430@nixpkgs.nixlore.dev>
References: <539430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539430#issuecomment-5287942427
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Results look good. The output here seems to claim Windows 10, but it says Windows 11 Home 25H2 in the control panel.
```
PS C:\Users\Gregory Hellings\Downloads\pr539430-windows-arm64-atomic-test> Get-CimInstance Win32_OperatingSystem |
>>   Select-Object OSArchitecture, Version, BuildNumber

OSArchitecture       Version    BuildNumber
--------------       -------    -----------
ARM 64-bit Processor 10.0.26200 26200


PS C:\Users\Gregory Hellings\Downloads\pr539430-windows-arm64-atomic-test>
PS C:\Users\Gregory Hellings\Downloads\pr539430-windows-arm64-atomic-test> Get-CimInstance Win32_Processor |
>>   Select-Object Name, Architecture

Name                                 Architecture
----                                 ------------
Snapdragon (TM) 8cx Gen 2 @ 3.15 GHz           12


PS C:\Users\Gregory Hellings\Downloads\pr539430-windows-arm64-atomic-test> Get-FileHash .\*.exe, .\*.dll -Algorithm SHA256

Algorithm       Hash                                                                   Path
---------       ----                                                                   ----
SHA256          6C039FFEAAF3B7CD73BC5C71C542BB4FA74A12A1150DEA3AD9E9375ED50ACBDB       C:\Users\Gregory Hellings\Dow...
SHA256          679D7DE1EAAD7F7090D75BC76891D613D477F427021725B2E627F8CA323DDF88       C:\Users\Gregory Hellings\Dow...
SHA256          03B88BF3C0008F2C81504498FC06A7C17100B021CCE866834B70DE84BB69E410       C:\Users\Gregory Hellings\Dow...


PS C:\Users\Gregory Hellings\Downloads\pr539430-windows-arm64-atomic-test> 1..3 | ForEach-Object {
>>   .\atomic-cross-dll-test.exe 8 500000
>> }
native architecture: ARM64
threads: 8 (4 EXE, 4 DLL)
iterations per thread: 500000
expected: 4000000
observed: 4000000
PASS
native architecture: ARM64
threads: 8 (4 EXE, 4 DLL)
iterations per thread: 500000
expected: 4000000
observed: 4000000
PASS
native architecture: ARM64
threads: 8 (4 EXE, 4 DLL)
iterations per thread: 500000
expected: 4000000
observed: 4000000
PASS
```
https://github.com/user-attachments/assets/8809621a-ac41-4bab-9781-ef08a8655e11
