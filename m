From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] chicken: Run egg tests in installCheckPhase
Date: Wed, 04 Nov 2026 11:53:43 +0000
Message-ID: <573155.c6629904001@nixpkgs.nixlore.dev>
In-Reply-To: <573155@nixpkgs.nixlore.dev>
References: <573155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573155#issuecomment-6629904001
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood Ah cool, thanks for checking aarch64, too. I've now set my machine up to also be able to build `aarch64-linux`. Will look into how to do that for darwin, too, when I next find some spare cycles.

> I suspect some of these failures on other platforms are pre-existing, but there do seem to be some that are currently working on trunk, e.g. `chickenPackages_5.chickenEggs.{math,openssl}`.
> 
> It's possible the failures are legit, and they are currently broken, but happen to build.

Looks like that's at least the case for `math` which fails in `checkPhase` with an obscure error:

```
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }

Warning: error in group outside of tests

Error: (reverse) bad argument type - not a proper list: (7257415615307998967396728211129263114716991681296451376543577798900561843401706...

    1 test completed in 0.042 seconds.
    1 error (100%).
    0 out of 1 (0%) tests passed.
    -- done testing math.flonum ----------------------------------------------

csi: runtime.c:1579: CHICKEN_run: Assertion `C_restart_c == (C_temporary_stack_bottom - C_temporary_stack)' failed.
qemu: uncaught target signal 6 (Aborted) - core dumped
```

> In that case it might not be a bad idea to leave the failures as future work. It's hard to say without looking at them in more detail.

I will at least go over all of them once and report back / make patches when done. There's no hurry to get this merge after all IMHO. But your call :-)
