From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcapc: switch to codeberg
Date: Tue, 23 Dec 2025 02:47:46 +0000
Message-ID: <473044.c3684855219@nixpkgs.nixlore.dev>
In-Reply-To: <473044@nixpkgs.nixlore.dev>
References: <473044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473044#issuecomment-3684855219
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #473044
- Attribute: `pcapc`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).pcapc.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/wrkd87vanzyfwb34vd28kjqhqk24cc42-source.drv
building '/nix/store/wrkd87vanzyfwb34vd28kjqhqk24cc42-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://codeberg.org/post-factum/pcapc/archive/v1.0.1.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source> 100 13898 100 13898   0     0 21625     0  --:--:-- --:--:-- --:--:-- 21614
source> unpacking source archive /build/download.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --rebuild --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).pcapc'`
- **Status**: Exit Code: 0

Package Build Logs
```
checking outputs of '/nix/store/x948z11hc4s1yw149yq3mw8wyl78qa7h-pcapc-1.0.1.drv'...
pcapc> Running phase: unpackPhase
pcapc> unpacking source archive /nix/store/hwvy80qlwmsqwlwbnv2pmsf1ny7z9jdz-source
pcapc> source root is source
pcapc> Running phase: patchPhase
pcapc> Running phase: updateAutotoolsGnuConfigScriptsPhase
pcapc> Running phase: configurePhase
pcapc> no configure script, doing nothing
pcapc> Running phase: buildPhase
pcapc> build flags: SHELL=/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash PREFIX=/nix/store/fkz6zwg1pz27in5rgkslzv6lcylpcmfb-pcapc-1.0.1
pcapc> gcc -O3 -Wall -Wextra -pedantic -fstack-protector-strong -fno-plt -c pcapc.c
pcapc> gcc -O3 -Wall -Wextra -pedantic -fstack-protector-strong -fno-plt pcapc.o -lpcap -o pcapc
pcapc> Running phase: installPhase
pcapc> install flags: SHELL=/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash PREFIX=/nix/store/fkz6zwg1pz27in5rgkslzv6lcylpcmfb-pcapc-1.0.1 install
pcapc> install -Dm0755 pcapc /nix/store/fkz6zwg1pz27in5rgkslzv6lcylpcmfb-pcapc-1.0.1/bin/pcapc
pcapc> Running phase: fixupPhase
pcapc> shrinking RPATHs of ELF executables and libraries in /nix/store/fkz6zwg1pz27in5rgkslzv6lcylpcmfb-pcapc-1.0.1
pcapc> shrinking /nix/store/fkz6zwg1pz27in5rgkslzv6lcylpcmfb-pcapc-1.0.1/bin/pcapc
pcapc> checking for references to /build/ in /nix/store/fkz6zwg1pz27in5rgkslzv6lcylpcmfb-pcapc-1.0.1...
pcapc> patching script interpreter paths in /nix/store/fkz6zwg1pz27in5rgkslzv6lcylpcmfb-pcapc-1.0.1
pcapc> stripping (with command strip and flags -S -p) in  /nix/store/fkz6zwg1pz27in5rgkslzv6lcylpcmfb-pcapc-1.0.1/bin

```
