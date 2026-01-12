From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dotnetCorePackages.dotnet_10.vmr
Date: Mon, 12 Jan 2026 14:18:16 +0000
Message-ID: <479348.c3738781317@nixpkgs.nixlore.dev>
In-Reply-To: <479348@nixpkgs.nixlore.dev>
References: <479348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479348#issuecomment-3738781317
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here on **aarch64-darwin** (nix-darwin) while building helix editor which depends on marksman (dotnet-based Markdown LSP).

```
dotnet-stage0-vmr> error CS7035: The specified version string '7.1.2.70112' does not conform to the recommended format - major.minor.build.revision
dotnet-stage0-vmr> [.../azure-activedirectory-identitymodel-extensions-for-dotnet/src/Microsoft.IdentityModel.Abstractions/Microsoft.IdentityModel.Abstractions.csproj::TargetFramework=netstandard2.0]
dotnet-stage0-vmr> Build FAILED.
```

This is the **Y2026 bug** - the version string includes a date-based component that exceeds UInt16 max (65535) starting January 2026.

**Root cause**: https://github.com/dotnet/dotnet/issues/4037

**Upstream fix**: https://github.com/dotnet/dotnet/pull/4043 (hardcodes the version instead of dynamic date calculation)

This affects all dotnet source builds (dotnet 8, 10, etc.) and any packages depending on dotnet runtime (marksman, fsautocomplete, etc.).
