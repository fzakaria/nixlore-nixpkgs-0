From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Moving `format` to `pyproject`
Date: Sat, 18 Jul 2026 17:39:19 +0000
Message-ID: <515974.c5012258587@nixpkgs.nixlore.dev>
In-Reply-To: <515974@nixpkgs.nixlore.dev>
References: <515974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515974#issuecomment-5012258587
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I made [a script](https://gist.github.com/Ambossmann/36afe630a0d55e3d6217a6334ce41157) to get packages that are actually already fixed but don't have a linked PR here:
> 
>     * i3-balance-workspace: [various: migrate i3 window managers to by-name, modernize derivations #491803](https://github.com/NixOS/nixpkgs/pull/491803)
> 
>     * i3-resurrect: [various: migrate i3 window managers to by-name, modernize derivations #491803](https://github.com/NixOS/nixpkgs/pull/491803)
> 
>     * jellyfishne: Doesn't seem to exist. If jellyfish is meant, that was fixed with [treewide: change `format = "pyproject"/"other";` to `pyproject = true/false;` #515980](https://github.com/NixOS/nixpkgs/pull/515980)
> 
>     * keepkey-agent: [python3Packages.libagent: 0.15.0 -> 0.16.1, hardcode pinentry path #499027](https://github.com/NixOS/nixpkgs/pull/499027)
> 
>     * ledger-agent: [python3Packages.libagent: 0.15.0 -> 0.16.1, hardcode pinentry path #499027](https://github.com/NixOS/nixpkgs/pull/499027)
> 
>     * m2r: [ m2r: drop as it was marked broken for 4 years, also drop its users #524639](https://github.com/NixOS/nixpkgs/pull/524639)
> 
>     * picard: [picard: fix eval & build on Darwin with avoiding unsupported dependencies #515936](https://github.com/NixOS/nixpkgs/pull/515936)
> 
>     * picosnitch: [picosnitch: 1.0.3 -> 2.1.1 #527851](https://github.com/NixOS/nixpkgs/pull/527851)
> 
>     * pylint-exit: [ m2r: drop as it was marked broken for 4 years, also drop its users #524639](https://github.com/NixOS/nixpkgs/pull/524639)
> 
>     * python313Packages.afsapi: [home-assistant: 2026.4.4 -> 2026.5.0 #517365](https://github.com/NixOS/nixpkgs/pull/517365)
> 
>     * python313Packages.airthings-cloud: [python3Packages.airthings-cloud: 0.2.0 -> 0.3.0 #511108](https://github.com/NixOS/nixpkgs/pull/511108)
> 
>     * python313Packages.arabic-reshaper: [pretix: 2026.4.2 -> 2026.5.0 #525036](https://github.com/NixOS/nixpkgs/pull/525036)
> 
>     * python313Packages.aspy-refactor-imports: [python3Packages.aspy-refactor-imports: drop #523031](https://github.com/NixOS/nixpkgs/pull/523031)
> 
>     * python313Packages.azure-mgmt-policyinsights: [python3Packages.azure-mgmt-policyinsights: 1.0.0 -> 1.0.1 #524179](https://github.com/NixOS/nixpkgs/pull/524179)
> 
>     * python313Packages.bitmath: [python3Packages.bitmath: 1.3.3.1 -> 2.1.1, python3Packages.osxphotos: 0.75.1 -> 0.75.9 #524189](https://github.com/NixOS/nixpkgs/pull/524189)
> 
>     * python313Packages.chromaprint: [ m2r: drop as it was marked broken for 4 years, also drop its users #524639](https://github.com/NixOS/nixpkgs/pull/524639)
> 
>     * python313Packages.convertdate: [python3Packages.convertdate: 2.4.0 -> 2.4.1 #518100](https://github.com/NixOS/nixpkgs/pull/518100)
> 
>     * python313Packages.cypari2: [sage: 10.7 -> 10.9 #524260](https://github.com/NixOS/nixpkgs/pull/524260)
> 
>     * python313Packages.django-mdeditor: [python3.pkgs.django-mdeditor: drop #515503](https://github.com/NixOS/nixpkgs/pull/515503)
> 
>     * python313Packages.duct-py: [python3Packages.duct-py: fix build #502906](https://github.com/NixOS/nixpkgs/pull/502906)
> 
>     * python313Packages.fusepy: [python3Packages.fusepy: use fuse3 #525776](https://github.com/NixOS/nixpkgs/pull/525776)
> 
>     * python313Packages.fvs: [fvs2: init at 0.1.5; bottles-unwrapped: add fvs2 #511730](https://github.com/NixOS/nixpkgs/pull/511730)
> 
>     * python313Packages.jmespath: [python3Packages.jmespath: 1.0.1 -> 1.1.0 #514842](https://github.com/NixOS/nixpkgs/pull/514842)
> 
>     * python313Packages.konnected: [home-assistant: 2026.5.4 -> 2026.6.0 #527384](https://github.com/NixOS/nixpkgs/pull/527384)
> 
>     * python313Packages.libusbsio: [python3Packages.spsdk: 3.6.0 -> 3.9.0 #528570](https://github.com/NixOS/nixpkgs/pull/528570)
> 
>     * python313Packages.marisa: [marisa: 0.3.0 -> 0.3.1 #458247](https://github.com/NixOS/nixpkgs/pull/458247)
> 
>     * python313Packages.mpmath: [python3Packages.diofant fix build; python3Packages.mpmath: 1.3.0 -> 1.4.1 #502465](https://github.com/NixOS/nixpkgs/pull/502465)
> 
>     * python313Packages.pamela: [python3Packages.jupyterhub: 5.4.4 -> 5.4.5 #516186](https://github.com/NixOS/nixpkgs/pull/516186)
> 
>     * python313Packages.pims: [python3Packages.pims: fix tests #526365](https://github.com/NixOS/nixpkgs/pull/526365)
> 
>     * python313Packages.pyintesishome: [python3Packages.pyintesishome: 1.8.5 -> 1.8.7 #515905](https://github.com/NixOS/nixpkgs/pull/515905)
> 
>     * python313Packages.python-openzwave: [openzwave, python3Packages.python-openzwave: drop #519942](https://github.com/NixOS/nixpkgs/pull/519942)
> 
>     * python313Packages.simple-dftd3: [simple-dftd3, python3Packages.[pyscf, simple-dft3]: update and fix builds #517332](https://github.com/NixOS/nixpkgs/pull/517332)
> 
>     * python313Packages.sympy: [python3Packages.sympy: add GaetanLepage to maintainers #522319](https://github.com/NixOS/nixpkgs/pull/522319)
> 
>     * python313Packages.ultraheat-api: [home-assistant: 2026.5.4 -> 2026.6.0 #527384](https://github.com/NixOS/nixpkgs/pull/527384)
> 
>     * python313Packages.vsure: [python3Packages.vsure: 2.6.8 -> 2.6.9 #520368](https://github.com/NixOS/nixpkgs/pull/520368)
> 
>     * termdown: [termdown: 1.18.0 -> 2.0.0 #519538](https://github.com/NixOS/nixpkgs/pull/519538)
> 
>     * twitch-chat-downloader: [various: migrate to by-name #517544](https://github.com/NixOS/nixpkgs/pull/517544)
> 
> 
> This data is based on the `nixos-unstable` my system is built from. As such it could have missed some recently fixed packages, but it shouldn't have any packages fixed in super new PRs which haven't been added here yet.
> 
> Also, `python3Packages.dogtail` has an open draft PR at [#504020](https://github.com/NixOS/nixpkgs/pull/504020), but the last change to that was done 3 months ago.

Could someone with commit rights, or @Sigmanificient edit the message to mark them done in the other one, for the same reason as stated above. (and mark this as resolved.)
