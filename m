From: "heitorPB" <heitorPB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: orca-slicer: can't install due to dependency on insecure package
Date: Fri, 01 Aug 2025 11:56:51 +0000
Message-ID: <429433.c3144324104@nixpkgs.nixlore.dev>
In-Reply-To: <429433@nixpkgs.nixlore.dev>
References: <429433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429433#issuecomment-3144324104
X-GitHub-Login: heitorPB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem is WxWidgets?
```console
❯ nix why-depends -a nixpkgs#orca-slicer nixpkgs#libsoup
evaluation warning: ‘libsoup’ has been renamed to ‘libsoup_2_4’
/nix/store/6hck0fcbzhyqnr0n4sb52da9klc9a45y-orca-slicer-v2.3.0
├───/nix/store/nncwkd0s296q0kcky0klx92wa1sj0clc-wxwidgets-3.1.7
│   ├───/nix/store/1n0k19risn6zai2prx9q2ccikgdimasj-libsoup-2.74.3
│   └───/nix/store/vn1a010wghs74rk2d061dl9fxd46dibd-webkitgtk-2.48.3+abi=4.0
│       └───/nix/store/1n0k19risn6zai2prx9q2ccikgdimasj-libsoup-2.74.3
└───/nix/store/vn1a010wghs74rk2d061dl9fxd46dibd-webkitgtk-2.48.3+abi=4.0
```
