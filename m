From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-support/vm: fix fillDiskWith*
Date: Fri, 24 Apr 2026 10:39:34 +0000
Message-ID: <513033.c4312540909@nixpkgs.nixlore.dev>
In-Reply-To: <513033@nixpkgs.nixlore.dev>
References: <513033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513033#issuecomment-4312540909
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TheNeikos I could/should've caught this with existing tests; these now pass:

```
for t in buildPatchelfInVM buildPatchelfInDebian buildHelloInVM buildStructuredAttrsHelloInVM buildHelloInFedora buildPcmanrmInVM;  do 
  echo $t
  nix-build --option pure-eval false --option allow-import-from-derivation true --attr tests.vmTools.$t;
done

buildPatchelfInVM
/nix/store/vza0hq15vv64z0cz3ciw9q0vxgp85pdz-patchelf-0.15.2
buildPatchelfInDebian
/nix/store/7pm7cpfr46ggsnq2lbdcdqf6bdfx23yr-patchelf-0.15.2
buildHelloInVM
/nix/store/iqq43nvhpp6s63iqscfmxfwva2rww2hm-hello-2.12.3
buildStructuredAttrsHelloInVM
/nix/store/x13378idcrpdm0jzcavpkpbf3hjz4qs6-hello-2.12.3
buildHelloInFedora
/nix/store/vxa0kf07kzl4h1kw2yv5pxhiqb9h105v-hello-2.12.3
buildPcmanrmInVM
/nix/store/yi7vgb2pz9j4iq3k9rfkm1738w4jhrap-pcmanfm-1.4.0
```

while `buildPatchelfInDebian` and `buildHelloInFedora` fail on master currently.

Also tested with the example in https://github.com/NixOS/nixpkgs/issues/505925 .
