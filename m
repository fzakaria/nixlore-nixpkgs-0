From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qtbase - materialgram & telegram-desktop & more packages on darwin
Date: Fri, 24 Oct 2025 08:59:04 +0000
Message-ID: <455059.c3441950614@nixpkgs.nixlore.dev>
In-Reply-To: <455059@nixpkgs.nixlore.dev>
References: <455059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455059#issuecomment-3441950614
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to override qtbase like this
```
    kdePackages = prev.kdePackages.overrideScope (sfinal: sprev: {
      qtbase = sprev.qtbase.override { withWayland = prev.stdenv.hostPlatform.isLinux; };
    });

```

But it seems that wayland dependency somehow still ends up in propogated build inputs
```
┃        … while evaluating derivation 'qtbase-6.10.0'
┃          whose name attribute is located at «github:NixOS/nixpkgs/de79463aa9128bf3e4a2c0ad377a63239e3f1543?narHash=sha256-LnHXQ9DJ1lFS0ySJilHJy8cxwmdKM/pAo/Uigif2dWU%3D»/pkgs/stdenv/generic/make-derivation.nix:544:13
┃
┃        … while evaluating attribute 'propagatedBuildInputs' of derivation 'qtbase-6.10.0'
┃          at «github:NixOS/nixpkgs/de79463aa9128bf3e4a2c0ad377a63239e3f1543?narHash=sha256-LnHXQ9DJ1lFS0ySJilHJy8cxwmdKM/pAo/Uigif2dWU%3D»/pkgs/stdenv/generic/make-derivation.nix:603:13:
┃           602|             depsHostHostPropagated = elemAt (elemAt propagatedDependencies 1) 0;
┃           603|             propagatedBuildInputs = elemAt (elemAt propagatedDependencies 1) 1;
┃              |             ^
┃           604|             depsTargetTargetPropagated = elemAt (elemAt propagatedDependencies 2) 0;

```
Not sure why, may be my override setup is not correct for this case.
