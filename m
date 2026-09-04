From: "FrameAutomata" <FrameAutomata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thonny: 4.1.7 -> 5.0.0, modernize
Date: Fri, 04 Sep 2026 20:35:22 +0000
Message-ID: <559879.r5117573000@nixpkgs.nixlore.dev>
In-Reply-To: <559879@nixpkgs.nixlore.dev>
References: <559879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559879#pullrequestreview-5117573000
X-GitHub-Login: FrameAutomata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_64-linux
- [x] executables tested on x86_64-linux
- [x] any change of upstream are verified
- [ ] the motives for any special packaging choices are documented *(see Possible improvements)*
- [x] all depending packages build
- [ ] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed *(N/A — no patches)*
- [ ] patches that are remotely available are fetched rather than vendored *(N/A — no patches)*

##### Tested

Built locally on x86_64-linux from the PR branch, then launched the GUI from a
desktop session with a throwaway `HOME` so nothing touched an existing Thonny
config:

- `print(sum(range(101)))` from the editor with F5 — correct result.
- Debugger (Ctrl+F5, then F7) — stepping works.
- Tools → Manage packages — opens, the package list populates, and it reaches
  PyPI (it reports current versions from the index).

`doCheck = false` here ("Tests need a DISPLAY"), so this is the only functional
coverage the change gets.

Not exercised: darwin, the MicroPython/flashing features, and installing a
package through the package manager (the store path is read-only).

##### Possible improvements

Neither of these is blocking, and the first is pre-existing rather than
introduced here.

1. **`wheel` is still an undeclared runtime dependency.** Upstream declares it
   in `[project] dependencies` at 5.0.0, and in `requirements.txt` at 4.1.7 with
   the reason attached: `# wheel is required by pipkin, which is currently
   vendored`. It is nonetheless importable at runtime, because `preFixup` does
   `--prefix PYTHONPATH : $PYTHONPATH:...` where `$PYTHONPATH` is the
   *build-time* value. With only the declared dependencies on the path,
   `import wheel` raises `ModuleNotFoundError`. The same leak is visible to
   users: Tools → Manage packages lists `uv_build`, `flit_core`, `installer`
   and `packaging` next to the real runtime dependencies.

   This PR already fixes one instance of exactly this pattern — 4.1.7 declared
   neither `setuptools` nor `wheel` and relied on the leak for both, and this
   PR declares `setuptools`. Adding `wheel` alongside it would finish the job.

2. **`__structuredAttrs = true` has no comment saying what it is for.** It is
   the one change in the diff that upstream's metadata does not explain. A
   one-line note on what it buys here would help the next person reading this
   file.

##### Comments

Worth flagging for anyone put off by the major version number: upstream
describes 5.0.0 as "an intermediate bug-fix release, mainly to add compatibility
with newer Python versions", and says "the major version number has been
increased only because of dependency upgrades in the bundles". Every item under
"Breaking changes" concerns the Windows and macOS installers, dropping the
prebuilt Linux bundles, and the XXL bundle — distribution channels nixpkgs does
not use, since it builds from source. So this reads as a much lower-risk bump
than 4 → 5 suggests.

The two dependency changes both check out against upstream at this tag:
`build-system` matches `requires = ["uv_build>=0.11.6,<0.12.0"]` with
`build-backend = "uv_build"` (nixpkgs' `uv-build` is 0.11.28, inside that
range), and `setuptools` is declared in upstream's `[project] dependencies`.

Build check run on my [nixpkgs-review-gha](https://github.com/FrameAutomata/nixpkgs-review-gha)
fork: https://github.com/FrameAutomata/nixpkgs-review-gha/actions/runs/33889232233

Parts of this comment were drafted with an AI assistant (Claude) and checked by me.
