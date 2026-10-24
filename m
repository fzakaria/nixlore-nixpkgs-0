From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ki-ng: init at 0.0.20a; ki: switch to use maintained fork
Date: Sat, 24 Oct 2026 15:01:48 +0000
Message-ID: <575506.c6385742152@nixpkgs.nixlore.dev>
In-Reply-To: <575506@nixpkgs.nixlore.dev>
References: <575506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575506#issuecomment-6385742152
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### `aarch64-darwin` (sandbox = relaxed)
> ❌ 2 packages failed to build:
> 
>     * ki
> 
>     * ki.dist

[`python3.14-pyqt6` is failing on Darwin](https://github.com/eljamm/nixpkgs-review-gha/actions/runs/40101856916/job/120895507432#step:6:16030):

```shellSession
$ hydra-check --arch aarch64-darwin python314Packages.pyqt6
Build Status for python314Packages.pyqt6.aarch64-darwin on jobset nixpkgs/unstable
https://hydra.nixos.org/job/nixpkgs/unstable/python314Packages.pyqt6.aarch64-darwin
✖ (Failed)             python3.14-pyqt6-6.11.0  2026-10-23  https://hydra.nixos.org/build/350283333
✖ (Dependency failed)  python3.14-pyqt6-6.11.0  2026-10-20  https://hydra.nixos.org/build/350015165
✖ (Aborted)            python3.14-pyqt6-6.11.0  2026-10-18  https://hydra.nixos.org/build/349581808
✔                      python3.14-pyqt6-6.11.0  2026-10-14  https://hydra.nixos.org/build/347252622
✔                      python3.14-pyqt6-6.11.0  2026-09-14  https://hydra.nixos.org/build/345395857
✖ (Dependency failed)  python3.14-pyqt6-6.11.0  2026-09-05  https://hydra.nixos.org/build/344297065
⏹ (Cancelled)          python3.14-pyqt6-6.11.0  2026-09-04  https://hydra.nixos.org/build/344290217
✖ (Dependency failed)  python3.14-pyqt6-6.11.0  2026-09-02  https://hydra.nixos.org/build/344246067
✖ (Dependency failed)  python3.14-pyqt6-6.11.0  2026-09-02  https://hydra.nixos.org/build/344244304
✖ (Dependency failed)  python3.14-pyqt6-6.11.0  2026-08-27  https://hydra.nixos.org/build/343705298
```
