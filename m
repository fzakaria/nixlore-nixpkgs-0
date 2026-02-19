From: "mulatta" <mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextflow: 24.08.0-edge -> 25.10.2
Date: Thu, 19 Feb 2026 03:18:16 +0000
Message-ID: <479574.c3924450573@nixpkgs.nixlore.dev>
In-Reply-To: <479574@nixpkgs.nixlore.dev>
References: <479574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479574#issuecomment-3924450573
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rollf Thanks for the detailed analysis and for preparing bot the `nextflow-tests` and `nextflow-env-bash` branches.

I traced the root cause of #350183 through the upstream source. As you mentioned, the issue is that the existing revert logic only cover `launcher` (the command that invokes `.command.run`), but the `trace_cmd`, which is embedded in the `nxf_trace_linux()` function via the `command-trace.txt`template. When `trace_cmd` contains the nix store bash path and runs inside a docker container, it fails because /nix/store/.../bash doesn't exist there.

I considered `/usr/bin/env -S bash` approach, but i think to stay with the nix store bash path and patch `trace_cmd` is better for some reasons.. (bash path non-deterministic, contianer compatibility)

I adopted your test expansion (docker x trace, 4 combinations) from the `nextflow-tests` branch - that' exactly the coverage needs here. I'll open a PR shortly.

Regarding upstream, nextflow-io/nextflow#5696 is still draft after 1+ year. once it lands, we drop all of these patches entirely. Until then, i think extending the current revert approach is the safer path for nixpkgs.
