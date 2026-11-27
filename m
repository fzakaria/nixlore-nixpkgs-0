From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] freqtrade: init at 2026.10, init module
Date: Fri, 27 Nov 2026 00:13:26 +0000
Message-ID: <540082.c7206279268@nixpkgs.nixlore.dev>
In-Reply-To: <540082@nixpkgs.nixlore.dev>
References: <540082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540082#issuecomment-7206279268
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/compare/824ec4846cc06bc369fa1ffd0a898cd85893b1de..2b2177ebb542e63329cb2200a57373afbbf60654 fixes failure of `python31{3,4}Packages.ccxt` due to multiple version of `idna` exists in its dependency closure:
```log
[...]
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Found duplicated packages in closure for dependency 'idna': 
  idna 3.18 (/nix/store/pwr7i0q5s3hlb8s37hcifj3brrmjbqc9-python3.14-idna-3.18)
    dependency chain:
      this derivation: /nix/store/73y0z5a722nlf7i3c4lnp48353np43yr-python3.14-aiohttp-3.14.5
      ...depending on: /nix/store/66i88nlr39z5lzp7rwhjd4f0lahk901d-python3.14-yarl-1.25.1
      ...depending on: /nix/store/pwr7i0q5s3hlb8s37hcifj3brrmjbqc9-python3.14-idna-3.18
  idna 3.20 (/nix/store/jwpg479xrp07vkx3xxh94hxhnpxawm6m-python3.14-idna-3.20)
    dependency chain:
      this derivation: /nix/store/73y0z5a722nlf7i3c4lnp48353np43yr-python3.14-aiohttp-3.14.5
      ...depending on: /nix/store/ka5pkrg0agb2payjracgjcyfkyv6n8sa-python3.14-aiodns-4.0.4
      ...depending on: /nix/store/aks4j1agviycygprawgir2vbinfaxpxx-python3.14-pycares-5.0.1
      ...depending on: /nix/store/jwpg479xrp07vkx3xxh94hxhnpxawm6m-python3.14-idna-3.20

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
```
