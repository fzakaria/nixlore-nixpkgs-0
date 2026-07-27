From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wayprompt
Date: Mon, 27 Jul 2026 22:18:13 +0000
Message-ID: <545176.c5097415975@nixpkgs.nixlore.dev>
In-Reply-To: <545176@nixpkgs.nixlore.dev>
References: <545176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545176#issuecomment-5097415975
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've ported wayprompt to Zig 0.16, which fixes the issue mentioned above.  You can use my fork with this overlay:
```nix
(final: prev: {
  wayprompt =
    let
      version = "0.1.2-mzte.2";
      src = final.fetchFromGitea {
        domain = "git.mzte.de";
        owner = "LordMZTE";
        repo = "wayprompt";
        tag = "v${version}";
        hash = "sha256-2JMSbuj0VTOq7kvTqEvJRw3aZBcEfC/wZQIGp/BxMno=";
      };
      deps = final.zig_0_16.fetchDeps {
        inherit version src;
        pname = "wayprompt";
        hash = "sha256-uVkeLJgvdc6c7xmNUdWlUS1f3fx8cCIV/raw2prP4O4=";
      };
    in
    prev.wayprompt.overrideAttrs {
      inherit version src;

      nativeBuildInputs = with final; [
        zig_0_16
        pkg-config
        wayland
        wayland-scanner
        scdoc
      ];

      zigBuildFlags = [ ];

      preBuild = ''
        ln -sf "${deps}" "$ZIG_GLOBAL_CACHE_DIR/p"
      '';
    };
})
```

Code: https://git.mzte.de/LordMZTE/wayprompt

I've also gotten in touch with the upstream developer to get this merged in case he's interested.

EDIT: Update version following a [bug](https://git.mzte.de/LordMZTE/wayprompt/commit/37e3c06743b55e8d06c7d7ec6471f11b9cb98b77) in my fork.

EDIT: This overlay no longer works since wayprompt has been removed from nixpkgs.  Instead, the repo now has a flake you can simply pull in.
