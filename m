From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: soundsource: hash mismatch in fixed-output derivation
Date: Wed, 19 Nov 2025 08:40:18 +0000
Message-ID: <463091.c3551455479@nixpkgs.nixlore.dev>
In-Reply-To: <463091@nixpkgs.nixlore.dev>
References: <463091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463091#issuecomment-3551455479
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to replicate it with

```
$ nix run github:NixOS/nixpkgs/11b91307b42fd16f96ed31e5d7f344a490f03aa9#soundsource --impure
error: hash mismatch in fixed-output derivation '/nix/store/szjzfqvlf0681lnagns96p8pvxbdsv01-SoundSource.zip.drv':
        likely URL: https://web.archive.org/web/20251025135445/https://cdn.rogueamoeba.com/soundsource/download/SoundSource.zip
         specified: sha256-qjX+po4wOS2VzHfxSsVTysrFiP+ngoliler4RSM4dk8=
            got:    sha256-/de2JbaqymAv0hS6eW1NjcTpCJF1oXeprUu7/oSH/YI=
error: 1 dependencies of derivation '/nix/store/r10s69ahaikc677hk8w5iiclv3wxk03d-soundsource-5.8.9.drv' failed to build
```

That's weird, since hash worked at the time...

In any case I will make a PR to fix it
