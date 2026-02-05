From: "ethnt" <ethnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracearr: init at 2.5.1
Date: Thu, 05 Feb 2026 15:33:29 +0000
Message-ID: <486972.c3854420169@nixpkgs.nixlore.dev>
In-Reply-To: <486972@nixpkgs.nixlore.dev>
References: <486972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486972#issuecomment-3854420169
X-GitHub-Login: ethnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossSmyth Updated to have a custom `installHook`, unfortunate that the hooks don't work properly. I can take a look (in a separate PR) into a custom PNPM install hook.

In regards to `patchelf`, I was getting these errors during the `fixupPhase`:

```
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-build-tracearr-1.4.12.drv-0/b/ in /nix/store/rl7fxqcnrxjjalnm4jdkq1p3r5jpp4xl-tracearr-1.4.12...
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
_: line 2: patchelf: command not found
```

Are these fine to ignore, or should I re-add `patchelf` to the build inputs?
