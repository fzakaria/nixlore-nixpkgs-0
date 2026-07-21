From: "julien-noblet" <julien-noblet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openscad-unstable
Date: Tue, 21 Jul 2026 20:50:45 +0000
Message-ID: <543373.c5038917801@nixpkgs.nixlore.dev>
In-Reply-To: <543373@nixpkgs.nixlore.dev>
References: <543373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543373#issuecomment-5038917801
X-GitHub-Login: julien-noblet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the same issue! As a temporary workaround, I used the following override in my Nix configuration:

```nix
    pkgs.openscad-unstable.overrideAttrs (oldAttrs: {
      cmakeFlags =
        (builtins.filter (flag: !(lib.hasPrefix "-DCMAKE_EXE_LINKER_FLAGS=" flag)) (oldAttrs.cmakeFlags or [ ]))
        ++ [ "-DCMAKE_EXE_LINKER_FLAGS=-fuse-ld=bfd" ];
    })
```
