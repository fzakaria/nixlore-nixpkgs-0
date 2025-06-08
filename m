From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.{vapoursynth-havsfunc,vsjetpack,jetpytools},vapoursynth-{akarin,zip}: init
Date: Sun, 08 Jun 2025 02:30:19 +0000
Message-ID: <331833.c2953436249@nixpkgs.nixlore.dev>
In-Reply-To: <331833@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833#issuecomment-2953436249
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, to be honest the amount of change requested discouraged me to work on the pr (at a time where i was less comfortable with nix). I also had not realized that is clearly a lot of duplication in them :sweat_smile: 

Anyway, the pr dep tree has been reduced significantly in the meantime, thanks to the introduction of `vsjetpack` which replace `vsdenoise`, `vsscale`, `vsaa`, `vsmasktools`, `vsrgtools`, `vsexprtools`, `vskernels` and `vstools`!

Before:
```
[x] vapoursynth-havsfunc
 └ [x] vsdenoise
    ├ [x] vsscale
    ├ [x] vsmasktools
    │  ├ [x] TCanny
    │  ├ [x] TEdgeMask
    │  ├ [x] AWarpSharp2
    │  └ [x] warpsharp (AWarpSharp2SF)
    └ [x] vsaa
       ├ [x] vskernels
       │  └ [x] vstools
       │     └ [x] stgpytools
       └ [x] vsrgtools
          ├ [x] vspyplugin
          │  └ [x] vsexprtools
          ├ [x] vs-removegrain (RGVS)
          ├ [x] RGSF
          └ [X] Akarin Expr
```
After:
```
[x] vapoursynth-havsfunc
 └ [x] vsjetpack
    ├ [x] jetpytools
    ├ [x] vapoursynth-akarin ("Akarin Expr" on the previous tree)
    └ [x] vapoursynth-zip

```
