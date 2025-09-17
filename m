From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] fastcdr: 2.3.0 -> 2.3.1
Date: Wed, 17 Sep 2025 21:51:00 +0000
Message-ID: <443864.c3304667087@nixpkgs.nixlore.dev>
In-Reply-To: <443864@nixpkgs.nixlore.dev>
References: <443864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443864#issuecomment-3304667087
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It says

> The job has exceeded the maximum execution time of 15m0s

Which tallies with the timeout we have configured: https://github.com/NixOS/nixpkgs/blob/a59176742a67ee7769af32589415c580fb903cfe/.github/workflows/eval.yml#L72

And the job claims to have run for 18m 48s, which _does_ exceed 15m.

@wolfgangwalther is there a reason we have the timeout so low? EDIT: I guess in this case it's fine, since the eval itself only took ~2m.

In this case, it looks like it was the [cachix post-step](https://github.com/NixOS/nixpkgs/actions/runs/17810203744/job/50631852640?pr=443864) that took an unexpectedly long time (16m 2s)... Maybe we ran into some network issues uploading to cachix?

Details
```
  [2025-09-17 20:45:21][Info][retry:0] Pushing /nix/store/r2d7fs8zbijiwiimjliknw8k97rd9gjp-attrpaths-superset.json
  [2025-09-17 20:45:23][Info] Pushed /nix/store/r2d7fs8zbijiwiimjliknw8k97rd9gjp-attrpaths-superset.json
  [2025-09-17 20:46:30][Info][retry:0] Pushing /nix/store/cm2ahkgz733csnjbklwqhikxk33sbgsk-nixpkgs-eval-aarch64-darwin
  [2025-09-17 20:46:33][Info] Pushed /nix/store/cm2ahkgz733csnjbklwqhikxk33sbgsk-nixpkgs-eval-aarch64-darwin
  [2025-09-17 20:46:55][Info][retry:0] Pushing /nix/store/nrg76zr46fimq8wmsdhysvznjrs8wcj3-diff
  /home/runner/.nix-profile/bin/cachix daemon stop --socket /home/runner/work/_temp/cachix-daemon-N63K74/daemon.sock
  [2025-09-17 20:46:58][Info] Shutting down daemon...
  [2025-09-17 20:46:58][Info] Remaining store paths: 1
  [2025-09-17 21:02:58][Info] Pushed /nix/store/nrg76zr46fimq8wmsdhysvznjrs8wcj3-diff
  [2025-09-17 21:02:58][Info] Daemon shut down. Exiting.
```
To unblock the PR, I'll restart the workflow. EDIT: someone beat me to it
