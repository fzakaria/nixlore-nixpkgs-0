From: "Kruziikrel13" <Kruziikrel13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grayjay: 10 -> 12
Date: Sat, 18 Oct 2025 05:45:28 +0000
Message-ID: <453129.c3417835218@nixpkgs.nixlore.dev>
In-Reply-To: <453129@nixpkgs.nixlore.dev>
References: <453129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453129#issuecomment-3417835218
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't get this to build. Assumedly I've missed something somewhere in the upgrade process @samfundev 

```
error: Cannot build '/nix/store/nwc9nqirbqdh3m46qhi81w1m14xxpjmw-grayjay-11.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/9rg6f0ldbv96zlcg4dz768zc3lmd01b0-grayjay-11
       Last 24 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/dw9m4083q9k8ipdhlrig8iwygm79mcfy-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: configureNuget
       > The template "NuGet Config" was created successfully.
       >
       > Processing post-creation actions...
       >
       >
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Executing dotnetConfigureHook
       >   Determining projects to restore...
       >   Skipping project "/build/source/Grayjay.Engine/Grayjay.Engine/Grayjay.Engine.csproj" because it was not found.
       >   Skipping project "/build/source/FUTO.MDNS/FUTO.MDNS/FUTO.MDNS.csproj" because it was not found.
       >   Skipping project "/build/source/SyncServer/SyncClient/SyncClient.csproj" because it was not found.
       >   Skipping project "/build/source/SyncServer/SyncShared/SyncShared.csproj" because it was not found.
       >   Skipping project "/build/source/Grayjay.Engine/Grayjay.Engine/Grayjay.Engine.csproj" because it was not found.
       >   Skipping project "/build/source/FUTO.MDNS/FUTO.MDNS/FUTO.MDNS.csproj" because it was not found.
       >   Skipping project "/build/source/SyncServer/SyncClient/SyncClient.csproj" because it was not found.
       >   Skipping project "/build/source/SyncServer/SyncShared/SyncShared.csproj" because it was not found.
       > /build/source/Grayjay.ClientServer/Grayjay.ClientServer.csproj : error NU1101: Unable to find package FCastSenderSDKDotnet. No packages exist with this id in source(s): _nix
       >   Failed to restore /build/source/Grayjay.ClientServer/Grayjay.ClientServer.csproj (in 113 ms).
       For full logs, run:
         nix log /nix/store/nwc9nqirbqdh3m46qhi81w1m14xxpjmw-grayjay-11.drv
```


Attempting to generate and run fetch-deps also fails.
`./result`
```
Running phase: unpackPhase
unpacking source archive /nix/store/dw9m4083q9k8ipdhlrig8iwygm79mcfy-source
source root is source
Running phase: patchPhase
Running phase: configureNuget
The template "NuGet Config" was created successfully.

Processing post-creation actions...



Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Executing dotnetConfigureHook
  Determining projects to restore...
  Skipping project "/tmp/fetch-deps-grayjay-11.s0EQTu/source/Grayjay.Engine/Grayjay.Engine/Grayjay.Engine.csproj" because it was not found.
  Skipping project "/tmp/fetch-deps-grayjay-11.s0EQTu/source/FUTO.MDNS/FUTO.MDNS/FUTO.MDNS.csproj" because it was not found.
  Skipping project "/tmp/fetch-deps-grayjay-11.s0EQTu/source/SyncServer/SyncClient/SyncClient.csproj" because it was not found.
  Skipping project "/tmp/fetch-deps-grayjay-11.s0EQTu/source/SyncServer/SyncShared/SyncShared.csproj" because it was not found.
  Skipping project "/tmp/fetch-deps-grayjay-11.s0EQTu/source/Grayjay.Engine/Grayjay.Engine/Grayjay.Engine.csproj" because it was not found.
  Skipping project "/tmp/fetch-deps-grayjay-11.s0EQTu/source/FUTO.MDNS/FUTO.MDNS/FUTO.MDNS.csproj" because it was not found.
  Skipping project "/tmp/fetch-deps-grayjay-11.s0EQTu/source/SyncServer/SyncClient/SyncClient.csproj" because it was not found.
  Skipping project "/tmp/fetch-deps-grayjay-11.s0EQTu/source/SyncServer/SyncShared/SyncShared.csproj" because it was not found.
  Restored /tmp/fetch-deps-grayjay-11.s0EQTu/source/Grayjay.ClientServer/Grayjay.ClientServer.csproj (in 641 ms).
MSBUILD : error MSB1009: Project file does not exist.
Switch: Grayjay.Engine/Grayjay.Engine/Grayjay.Engine.csproj
```

and running `nix-update -u grayjay` just hangs indefinitely
