From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildDotnetModule: dotnetConfigureHook fails if packages.lock.json files were generated without `--runtime` flag
Date: Wed, 22 Oct 2025 03:34:07 +0000
Message-ID: <454432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454432
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `dotnet restore` command used in `buildDotnetModule` uses the `--runtime` flag:

https://github.com/NixOS/nixpkgs/blob/5e2e9c2ea67c5ae6a70f55476a0fd195c08581be/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh#L29-L39

However, this will fail if `packages.lock.json` was created without `--runtime` flag. For example:

```shell
#!nix-shell -p dotnetCorePackages.sdk_9_0 git
git clone https://github.com/MonoMod/MonoMod.git
cd MonoMod/src/MonoMod.Utils
dotnet restore -p:ContinuousIntegrationBuild=true --runtime linux-x64
```

```console
    /home/ulysses/projects/forks/MonoMod/src/MonoMod.SourceGen.Internal/MonoMod.SourceGen.Internal.csproj : error NU1004: The project's runtime identifiers have changed from. Project's runtime identifiers: linux-x64, lock file's runtime identifiers .The packages lock file is inconsistent with the project dependencies so restore can't be run in locked mode. Disable the RestoreLockedMode MSBuild property or pass an explicit --force-evaluate option to run restore to update the lock file.
    /home/ulysses/projects/forks/MonoMod/src/MonoMod.Utils/MonoMod.Utils.csproj : error NU1004: The project's runtime identifiers have changed from. Project's runtime identifiers: linux-x64, lock file's runtime identifiers .The packages lock file is inconsistent with the project dependencies so restore can't be run in locked mode. Disable the RestoreLockedMode MSBuild property or pass an explicit --force-evaluate option to run restore to update the lock file.

Restore failed with 2 error(s) in 1.5s
```

A workaround is to set `dotnetRestoreFlags = [ "--force-evaluate" ];`.

CC @NixOS/dotnet.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/454432
