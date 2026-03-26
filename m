From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet-sdk: add withWorkloads support
Date: Thu, 26 Mar 2026 16:49:13 +0000
Message-ID: <498033.c4136556058@nixpkgs.nixlore.dev>
In-Reply-To: <498033@nixpkgs.nixlore.dev>
References: <498033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498033#issuecomment-4136556058
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another issue I noticed is this, after running 
```bash 
> sudo nix-collect-garbage -d && nix store optimise
```
I get a lot of errors as such:
```bash
warning: skipping suspicious writable file '/nix/store/xhxl5vhhx66nypfw39v9pz760sj7xrq7-dotnet-workload-pack-microsoft.android.runtime.35.android-x86-35.0.7/share/dotnet/packs/Microsoft.Android.Runtime.35.android-x86/35.0.105/Microsoft.Android.Runtime.35.android-x86.nuspec'
warning: skipping suspicious writable file '/nix/store/xhxl5vhhx66nypfw39v9pz760sj7xrq7-dotnet-workload-pack-microsoft.android.runtime.35.android-x86-35.0.7/share/dotnet/packs/Microsoft.Android.Runtime.35.android-x86/35.0.105/.signature.p7s'
warning: skipping suspicious writable file '/nix/store/xhxl5vhhx66nypfw39v9pz760sj7xrq7-dotnet-workload-pack-microsoft.android.runtime.35.android-x86-35.0.7/share/dotnet/packs/Microsoft.Android.Runtime.35.android-x86/35.0.105/THIRD-PARTY-NOTICES.TXT'
warning: skipping suspicious writable file '/nix/store/xhxl5vhhx66nypfw39v9pz760sj7xrq7-dotnet-workload-pack-microsoft.android.runtime.35.android-x86-35.0.7/share/dotnet/packs/Microsoft.Android.Runtime.35.android-x86/35.0.105/Microsoft.Android.Runtime.35.android-x86.nupkg'
warning: skipping suspicious writable file '/nix/store/xhxl5vhhx66nypfw39v9pz760sj7xrq7-dotnet-workload-pack-microsoft.android.runtime.35.android-x86-35.0.7/share/dotnet/packs/Microsoft.Android.Runtime.35.android-x86/35.0.105/LICENSE.TXT'
warning: skipping suspicious writable file '/nix/store/xhxl5vhhx66nypfw39v9pz760sj7xrq7-dotnet-workload-pack-microsoft.android.runtime.35.android-x86-35.0.7/share/dotnet/packs/Microsoft.Android.Runtime.35.android-x86/35.0.105/data/RuntimeList.xml'
```

This folder is left behind after cleanup: 
```bash
> ls -alh /nix/store/xhxl5vhhx66nypfw39v9pz760sj7xrq7-dotnet-workload-pack-microsoft.android.runtime.35.android-x86-35.0.7/share/dotnet/packs/Microsoft.Android.Runtime.35.android-x86/35.0.105/
Permissions Size User Date Modified Name
.rwxr--r--   26k root 13 Oct  2025  .signature.p7s
drwxr-xr-x     - root 23 Mar 18:26  data
.rwxr--r--  2.1k root 11 Sep  2025  Icon.png
.rwxr--r--  1.1k root 11 Sep  2025  LICENSE.TXT
.rwxr--r--   25M root 23 Mar 18:26  Microsoft.Android.Runtime.35.android-x86.nupkg
.rwxr--r--   929 root 11 Sep  2025  Microsoft.Android.Runtime.35.android-x86.nuspec
drwxr-xr-x     - root 23 Mar 18:26  runtimes
.rwxr--r--  145k root 11 Sep  2025  THIRD-PARTY-NOTICES.TXT
```

This occurs for other workloads too
