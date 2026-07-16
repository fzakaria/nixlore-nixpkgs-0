From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: roslyn-ls: include razor extensions
Date: Thu, 16 Jul 2026 13:31:55 +0000
Message-ID: <472357.c4992487521@nixpkgs.nixlore.dev>
In-Reply-To: <472357@nixpkgs.nixlore.dev>
References: <472357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472357#issuecomment-4992487521
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI this works:
```nix
          let
            dotnet-sdk = pkgs.dotnetCorePackages.sdk_10_0;
            version = "5.9.0-1.26303.1";
            rid = pkgs.dotnetCorePackages.systemToDotnetRid pkgs.stdenvNoCC.hostPlatform.system;
            ridHash =
              {
                osx-arm64 = "sha256-GMNxJQcoH5hAZfjUwq0pKGmcMZRrJzvIHkGTyX1syio=";
                linux-x64 = "sha256-33J9AuULIcapeJsUphecOPxgpsTqDLOnvyZWMUUfqyk=";
                linux-arm64 = "sha256-/Y+tcnk5DYFrq+0se+CDOUwWBcHV6RWfKomo5QogykA=";
              }
              .${rid};
          in
          pkgs.buildDotnetGlobalTool {
            inherit dotnet-sdk version;
            dotnet-runtime = dotnet-sdk;
            pname = "roslyn-language-server";
            nugetHash = "sha256-qRjyHLS/La7INGRdmfrD/Ub/VF9rZxU6EAV78tOM6YA=";
            nugetDeps = [
              (pkgs.dotnetCorePackages.fetchNupkg {
                pname = "roslyn-language-server.${rid}";
                inherit version;
                hash = ridHash;
                installable = true;
              })
            ];
          }
```

but not sure if this is preferable over the full from-source approach we have currently.
E.g. https://github.com/NixOS/nixpkgs/pull/542454 is newer than the nuget version.
Also, both approaches require a custom update script unfortunately.
