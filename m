From: "biscotty666" <biscotty666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: brlaser and allegro (lutris) - CMake compatibility error
Date: Thu, 09 Oct 2025 23:10:27 +0000
Message-ID: <449623.c3387746274@nixpkgs.nixlore.dev>
In-Reply-To: <449623@nixpkgs.nixlore.dev>
References: <449623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449623#issuecomment-3387746274
X-GitHub-Login: biscotty666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libosmium` and `luabind` are affected.
```
nix log /nix/store/srlln7c7hhcia020zrmx35hl8gkjf6yb-libosmium-2.22.0.drv

Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/1778axz3qjzldm0hg10r58gfm22l78c7-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_>
CMake Error at CMakeLists.txt:9 (cmake_minimum_required):
  Compatibility with CMake < 3.5 has been removed from CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
```
```
luabind> CMake Error at CMakeLists.txt:6 (cmake_minimum_required):
luabind>   Compatibility with CMake < 3.5 has been removed from CMake.
luabind>
luabind>   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
luabind>   to tell CMake that the project requires at least <min> but has been updated
luabind>   to work with policies introduced by <max> or earlier.
luabind>
luabind>   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
luabind>
luabind>
luabind> -- Configuring incomplete, errors occurred!
error: Cannot build '/nix/store/795lir0iahmq10nm1l333zcx731cqhpx-luabind-0.9.1.drv'.
       Reason: builder failed with exit code 1.
```
