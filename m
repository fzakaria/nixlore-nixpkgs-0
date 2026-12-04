From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gams: 25.0.2 -> 54.7.0, use SRI hash, migrate to by-name, use strictDeps and structuredAttrs, use finalAttrs
Date: Fri, 04 Dec 2026 15:22:08 +0000
Message-ID: <589202.rc4801782571@nixpkgs.nixlore.dev>
In-Reply-To: <589202.patch.eafa24cd4364@nixpkgs.nixlore.dev>
References: <589202@nixpkgs.nixlore.dev> <589202.patch.eafa24cd4364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589202#discussion_r4801782571
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gams/package.nix b/pkgs/by-name/ga/gams/package.nix

```suggestion
installPhase =
assert licenseFile != null;
''
     runHook preInstall
     mkdir -p "$out/bin" "$out/share/gams"
     cp -a * "$out/share/gams"

     cp ${licenseFile} $out/share/gams/gamslice.txt
   ''
+ lib.optionalString (optgamsFile != null) ''
     cp ${optgamsFile} $out/share/gams/optgams.def
     ln -s $out/share/gams/optgams.def $out/bin/optgams.def
   ''
+ "runHook postInstall";
```
also probably move the assertion out
