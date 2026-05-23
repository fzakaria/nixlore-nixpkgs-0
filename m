From: "pope" <pope@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: setuid use of bubblewrap is not supported in this build
Date: Sat, 23 May 2026 19:22:55 +0000
Message-ID: <523200.c4526315438@nixpkgs.nixlore.dev>
In-Reply-To: <523200@nixpkgs.nixlore.dev>
References: <523200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523200#issuecomment-4526315438
X-GitHub-Login: pope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mguerrajordao I was able to get this to work locally with a nix overlay.

```nix
nixpkgs.overlays [
  (_final: prev: let
    stable = import self.inputs.nixpkgs-stable {
      inherit (prev.stdenv.hostPlatform) system;
      config.allowUnfree = true;
    };
    in {
     inherit (stable) bubblewrap;
    })
];
```

I'm using nix flakes and that's where the inputs comes from and steam runs for me.
