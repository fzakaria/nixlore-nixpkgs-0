From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet-sdk: add withWorkloads support
Date: Mon, 23 Mar 2026 16:35:13 +0000
Message-ID: <498033.c4112003865@nixpkgs.nixlore.dev>
In-Reply-To: <498033@nixpkgs.nixlore.dev>
References: <498033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498033#issuecomment-4112003865
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How to use this with `dotnetCorePackages.combinePackages`? 
```nix
dotnet-combined = (with pkgs.dotnetCorePackages; 
      combinePackages [
        sdk_10_0-bin
        sdk_9_0-bin
        sdk_8_0-bin
      ]).withWorkloads [
        "maui"
        "maui-android"
        "maui-ios"
        "maui-maccatalyst"
        "wasm-tools"
        "aspire"
      ];
```
results in :
```bash
       error: No workload data for .NET combined. Supported: 8.0, 9.0, 10.0, 11.0.
```


EDIT: this seems to work 
```nix
dotnet-combined = (with pkgs.dotnetCorePackages; 
      combinePackages [
        (sdk_10_0-bin.withWorkloads [
            "maui"
            "maui-mobile"
            "maui-android"
            "maui-ios"
            "maui-maccatalyst"
            "android"
            "ios" 
            "maccatalyst" 
            "macos"
          ])
        sdk_9_0-bin
        sdk_8_0-bin
      ]);
```
