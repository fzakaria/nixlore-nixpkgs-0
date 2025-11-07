From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] container: 0.5.0 -> 0.6.0
Date: Fri, 07 Nov 2025 12:15:17 +0000
Message-ID: <459430.c3502230411@nixpkgs.nixlore.dev>
In-Reply-To: <459430@nixpkgs.nixlore.dev>
References: <459430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459430#issuecomment-3502230411
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get a valid Nix SRI hash, you can simply build the source derivation with the `hash` attribute set to an empty string (`""`), like so:

```nix
src = fetchurl {
  url = "https://github.com/apple/container/releases/download/${finalAttrs.version}/container-${finalAttrs.version}-installer-signed.pkg";
  hash = "";
  # Alternatively, `lib.fakeHash` also works.
  # hash = lib.fakeHash;
};
```
After running `nix-build . -A container.src`, you will get the following output:
```console
$ nix-build . -A container.src
warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
this derivation will be built:
  /nix/store/jlckijabadrbkyjg0xl6jbi8hf6khig5-container-0.6.0-installer-signed.pkg.drv
...
resolved derivation: '/nix/store/jlckijabadrbkyjg0xl6jbi8hf6khig5-container-0.6.0-installer-signed.pkg.drv' -> '/nix/store/f3apzg1rshc0wm2izkqf9kr9cgsb23p8-container-0.6.0-installer-signed.pkg.drv'...
building '/nix/store/f3apzg1rshc0wm2izkqf9kr9cgsb23p8-container-0.6.0-installer-signed.pkg.drv'...

trying https://github.com/apple/container/releases/download/0.6.0/container-0.6.0-installer-signed.pkg
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 51.5M  100 51.5M    0     0  6059k      0  0:00:08  0:00:08 --:--:-- 8242k
error: hash mismatch in fixed-output derivation '/nix/store/f3apzg1rshc0wm2izkqf9kr9cgsb23p8-container-0.6.0-installer-signed.pkg.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-RGL6a8EY+rOC5Er9zHfbMrYHQY4LyApOUPcFP1haOGY=
error: build of '/nix/store/jlckijabadrbkyjg0xl6jbi8hf6khig5-container-0.6.0-installer-signed.pkg.drv' failed
```
You can then use the hash Nix gives you in the error message, `sha256-RGL6a8EY+rOC5Er9zHfbMrYHQY4LyApOUPcFP1haOGY=`.

---

Alternatively, you can pre-fetch the file and calculate the SRI hash with the following oneliner, but please note this only works when the fetcher is `fetchurl` (or `fetchzip` with the `--unpack` flag):

```console
$ nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri $(nix-prefetch-url https://github.com/apple/container/releases/download/0.6.0/container-0.6.0-installer-signed.pkg)
path is '/nix/store/hi062yzbjf0qag4zaldjm6qbnwmcbcg2-container-0.6.0-installer-signed.pkg'
sha256-RGL6a8EY+rOC5Er9zHfbMrYHQY4LyApOUPcFP1haOGY=
```
