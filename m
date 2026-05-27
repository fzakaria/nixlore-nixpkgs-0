From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: remove unnecessary bwrap wrapper
Date: Wed, 27 May 2026 20:13:41 +0000
Message-ID: <524488.c4558298012@nixpkgs.nixlore.dev>
In-Reply-To: <524488@nixpkgs.nixlore.dev>
References: <524488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524488#issuecomment-4558298012
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I could patch it with this overlay:
```nix
final: prev: {
  gamescope = prev.gamescope.overrideAttrs (oa: {
    postPatch = (oa.postPatch or "") + ''
      substituteInPlace src/Utils/Process.cpp \
        --replace-fail 'RestoreFdLimit();' 'prctl(PR_CAP_AMBIENT, PR_CAP_AMBIENT_LOWER, 23, 0, 0); RestoreFdLimit();'
    '';
  });
}
```

Have fun!

EDIT: `23` is `CAP_SYS_NICE`, it should be declared when `HAVE_LIBCAP`, but it wasn't...
