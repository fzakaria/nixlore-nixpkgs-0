From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.dictd: init gcide at 0.54
Date: Tue, 29 Jul 2025 18:49:11 +0000
Message-ID: <427615.c3133660828@nixpkgs.nixlore.dev>
In-Reply-To: <427615@nixpkgs.nixlore.dev>
References: <427615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615#issuecomment-3133660828
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > In general, a `fooPhase` needs `runPhase preFoo` at the start and `runPhase postFoo` at the end. This is a limitation in the current phase framework of Nixpkgs, but it is what it is.
> > 
> > 
> > 🤔 I'm not sure if this is something I need to take action on, because I moved stuff to the `prePatch` phase as requested, but if it be more of a keep it in mind for any future packaging then I certainly will. And am grateful regardless!
> 
> I should have spelled it out, but in any case I simply meant `installPhase` and `buildPhase`

Heh, thanks!  I can be kinda dense, sometimes, and will for sure spend some quality time with the docs before submitting any new PRs

---

Edit 2025-07-29 05:36 UTC -- Uh, so skimming some other packages I'm seeing `runHook preInstall` within `installPhase` and, again, feel like I gotta ask if ya be asking for changes?  Like should I do `runPhase checkPhase` within the `installPhase` instead of leveraging the `doCheck = true` attribute?

```diff
   '';

-  doCheck = true;
   checkPhase = ''
@...@
   '';

   installPhase = ''
+   runPhase checkPhase
    install -Dm 0644 -t "$out/share/dictd/" ./gcide.{dict.dz,index};
```
