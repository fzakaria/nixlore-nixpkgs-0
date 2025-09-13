From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anyrun: version 25.9.0 - no search results, plugins don't load
Date: Sat, 13 Sep 2025 14:21:56 +0000
Message-ID: <442137.c3288451283@nixpkgs.nixlore.dev>
In-Reply-To: <442137@nixpkgs.nixlore.dev>
References: <442137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442137#issuecomment-3288451283
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so looks like upstream just doesn't package the `lib` directory (by default), amazing 😆

```
$ tree -L 3 $(nix build github:anyrun-org/anyrun/e71636fec37f9bce11520440b60ed6e96435bc56 --print-out-paths --no-link) 
/nix/store/lx5lpr5idzhynab1ykwbvn8517a18qh6-anyrun-25.9.1
└── bin
    └── anyrun
```

https://github.com/anyrun-org/anyrun/blob/e71636fec37f9bce11520440b60ed6e96435bc56/nix/packages/anyrun.nix#L15-L18

Works with `nix run github:anyrun-org/anyrun/e71636fec37f9bce11520440b60ed6e96435bc56#anyrun-with-all-plugins`, but it flickers horribly and spits out funny messages. Who knows why an app launcher needs to be hardware-accelerated 🙄 

```
Error reading applications plugin config: No such file or directory (os error 2)
Error reading directory /home/USER/.local/share/flatpak/exports/share: No such file or directory (os error 2)
Error reading directory /nix/profile/share: No such file or directory (os error 2)
Error reading directory /home/USER/.local/state/nix/profile/share: No such file or directory (os error 2)
Error reading directory /nix/var/nix/profiles/default/share: No such file or directory (os error 2)
MESA-INTEL: warning: ../src/intel/vulkan/anv_formats.c:949: FINISHME: support YUV colorspace with DRM format modifiers
MESA-INTEL: warning: ../src/intel/vulkan/anv_formats.c:981: FINISHME: support more multi-planar formats with DRM modifiers
```
