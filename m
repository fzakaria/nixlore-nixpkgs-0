From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffcut: init at 2.0
Date: Tue, 18 Aug 2026 05:19:14 +0000
Message-ID: <553568.rc3801233282@nixpkgs.nixlore.dev>
In-Reply-To: <553568.rc3797417432@nixpkgs.nixlore.dev>
References: <553568@nixpkgs.nixlore.dev> <553568.rc3797417432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553568#discussion_r3801233282
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/ffcut/package.nix b/pkgs/by-name/ff/ffcut/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ perlPackages.perl ];
> +
> +  patchPhase = ''
> +    patch < ${whichPatch}
> +  '';

Yea, it fails like that, and I'm not sure why, but I suspect that it has something to do with how the patches are applied by the builder:
```
error: Cannot build '/nix/store/aci8nv597klcn2dzbwar4jw6wkwh1pyc-ffcut-2.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/lzcx8glpjbh95751fzr7binp8ymihsr8-ffcut-2.0
       Last 14 log lines:
       > Running phase: unpackPhase
       > Running phase: patchPhase
       > applying patch /nix/store/czq64bf8rf1ij4qdiycgi3bkrq02gq0v-which.patch
       > can't find file to patch at input line 3
       > Perhaps you used the wrong -p or --strip option?
       > The text leading up to this was:
       > --------------------------
       > |--- ffcut 2026-04-03 06:01:49.000000000 -0500
       > |+++ ffcut  2026-04-04 12:15:22.841303648 -0500
       > --------------------------
       > File to patch:
       > Skip this patch? [y]
       > Skipping patch.
       > 4 out of 4 hunks ignored
       For full logs, run:
```
