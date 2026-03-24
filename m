From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet-sdk: add withWorkloads support
Date: Tue, 24 Mar 2026 07:35:03 +0000
Message-ID: <498033.c4116027582@nixpkgs.nixlore.dev>
In-Reply-To: <498033@nixpkgs.nixlore.dev>
References: <498033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498033#issuecomment-4116027582
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  What's the error you're seeing? 

As seen above: 
```bash
/nix/store/fb978fbhg5k3hwnyxl7g341qriq1v288-dotnet-sdk-9.0.312/share/dotnet/sdk/9.0.312/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.ImportWorkloads.targets(38,5): error NETSDK1147: To build this project, the following workloads must be installed: maui-android [/Users/a/app_repo/Mobile.App.csproj::TargetFramework=net9.0-android]
/nix/store/fb978fbhg5k3hwnyxl7g341qriq1v288-dotnet-sdk-9.0.312/share/dotnet/sdk/9.0.312/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.Sdk.ImportWorkloads.targets(38,5): error NETSDK1147: To install these workloads, run the following command: dotnet workload restore [/Users/a/app_repo/Mobile.App.csproj::TargetFramework=net9.0-android]
```
Same error appears for  both `*-bin` and source built sdks, with and without `combinePackages`. If in the target project `net9.0-android` is commented out with only `net9.0-ios` left the error is the same, but for ios workloads. I do have `global.json` set to the `9.0.312` and it matches with installed sdk in the above log.
