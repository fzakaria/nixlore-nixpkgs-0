From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: fix MinGW atomic runtime bootstrap
Date: Thu, 13 Aug 2026 21:56:01 +0000
Message-ID: <539430.c5286857887@nixpkgs.nixlore.dev>
In-Reply-To: <539430@nixpkgs.nixlore.dev>
References: <539430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539430#issuecomment-5286857887
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@greg-hellings Thanks—your Snapdragon 8cx / Windows 11 ARM laptop is exactly the target I need.

I built the self-contained test bundle from the current PR head, `43d3f7ed7e89a30e35a0433fdfa1824a5bb3e157`.

Archive SHA-256:

`4c0043161bc87b8af5997371c77323165040cc270f3a45c44077020113f8e970`

It contains:

- a native ARM64 test executable;
- a native ARM64 helper DLL;
- `libclang_rt.atomic_dynamic-aarch64.dll`;
- source, checksums, build information, and a short README.

It does not require Nix, a compiler, or installation. Extract the ZIP with all files in the same directory, then run this from PowerShell:

```powershell
Get-CimInstance Win32_OperatingSystem |
  Select-Object OSArchitecture, Version, BuildNumber

Get-CimInstance Win32_Processor |
  Select-Object Name, Architecture

Get-FileHash .\*.exe, .\*.dll -Algorithm SHA256

# Only if Windows has blocked the downloaded files:
Unblock-File .\*.exe, .\*.dll

1..3 | ForEach-Object {
  .\atomic-cross-dll-test.exe 8 500000
}
```

The test starts eight Windows threads, alternates the atomic operation between the EXE and helper DLL, and performs 500,000 increments per thread against the same non-lock-free three-byte value. Each run should report:

```text
native architecture: ARM64
threads: 8 (4 EXE, 4 DLL)
iterations per thread: 500000
expected: 4000000
observed: 4000000
PASS
```

Both PE modules import `__atomic_load` and `__atomic_compare_exchange` through the bundled shared compiler-rt atomic DLL. Three successful runs would give us useful evidence that the shared lock state works on actual WoA hardware; any loader error, mismatch, crash, or hang would be equally useful.

Please paste the full PowerShell and test output here. The small machine is a feature for once: contention is precisely what we want.

Bundle: [pr539430-windows-arm64-atomic-test.zip](https://github.com/user-attachments/files/31046769/pr539430-windows-arm64-atomic-test.zip)
