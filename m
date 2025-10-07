From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.coqutil: 0.0.6 -> 0.0.7
Date: Tue, 07 Oct 2025 15:22:35 +0000
Message-ID: <449500.rc2411025706@nixpkgs.nixlore.dev>
In-Reply-To: <449500.rc2410791772@nixpkgs.nixlore.dev>
References: <449500@nixpkgs.nixlore.dev> <449500.rc2410791772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449500#discussion_r2411025706
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/coqutil/default.nix b/pkgs/development/coq-modules/coqutil/default.nix
> @@ -25,11 +30,14 @@ mkCoqDerivation {
> [...]
>    releaseRev = v: "v${v}";
> +  release."0.0.7".sha256 = "sha256-A5QDQscZ9BUxxcGTI2RDYOKTZoCYexJQuGNl9i+Wt/g=";
>    release."0.0.6".sha256 = "sha256-c/ddrj0ahuaj9Zu7YBqK7Q0ur+LK7Fgaa//nxQpQcm4=";
>    release."0.0.5".sha256 = "sha256-vkZIAAr82GNuCGlCVRgSCj/nqIdD8FITBiX1a8fybqw=";
>  
>    nativeBuildInputs = [ findutils ];
>  
> +  propagatedBuildInputs = lib.optionals (lib.versionAtLeast "0.0.7" defaultVersion) [ stdlib ];

I got the arguments flipped here...

> need to override

I've checked a couple examples (namely Jasmin and a couple others, thanks for making Jasmin btw), and I really don't know why the inline version check won't work.

Is overriding the recommended pattern in Rocq package set or it makes a functional difference?

```console
$ nix repl -f .
Nix 2.31.2
Type :? for help.
Loading installable ''...
Added 25943 variables.
"7z2hashcat", AAAAAASomeThingsFailToEvaluate, AMB-plugins, ArchiSteamFarm, AusweisApp2, BeatSaberModManager, CHOWTapeModel, ChowCentaur, ChowKick, ChowPhaser, CoinMP, CuboCore, DisnixWebService, EBTKS, EmptyEpsilon, FIL-plugins, Fabric, HentaiAtHome, LAStools, LASzip
... and 25923 more; view with :ll
nix-repl> coqPackages_9_0.coqutil.version
"0.0.7"

nix-repl> coqPackages_9_0.coqutil.propagatedBuildInputs
[
  «derivation /nix/store/1042yqzs2a6dqna9yr74sxd5iliwgqhl-rocq-core9.0-stdlib-9.0.0.drv»
]

nix-repl> coqPackages_8_20.coqutil.version
"0.0.6"

nix-repl> coqPackages_8_20.coqutil.propagatedBuildInputs
[ ]
```
