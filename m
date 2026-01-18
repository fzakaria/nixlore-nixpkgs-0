From: "kulczwoj" <kulczwoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixinsight: rewrite
Date: Sun, 18 Jan 2026 01:38:20 +0000
Message-ID: <480103.c3764592291@nixpkgs.nixlore.dev>
In-Reply-To: <480103@nixpkgs.nixlore.dev>
References: <480103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480103#issuecomment-3764592291
X-GitHub-Login: kulczwoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes done:
1. remove `appname`, use string literal instead (from @SuperSandro2000 )
2. replace `${pname}` by string literal (from @SuperSandro2000 )
3. selectively inherit `meta`, drop redundant `mainProgram` (set automatically for `buildFHSEnv`) (from @Atemu )
4.  `extraPreBwrapCmds`: remove `|| exit 1` instances, add `set -e`( from @SuperSandro2000 )
5. add `libtensorflow-gpu` to `targetPkgs`, drop prepending to `LD_LIBRARY_PATH`, in `postInstall` in `default.nix` remove bundled `libtensorflow-cpu` for `cudaSupport = true` (from @Atemu and per [discussion](https://github.com/NixOS/nixpkgs/pull/480103#discussion_r2700601248))
6. improve & correct comment when defining `libtensorflow-gpu` (see [discussion](https://github.com/NixOS/nixpkgs/pull/480103#discussion_r2701034617)), adjust commit message accordingly, remove redundant `longDescription` in `libtensorflow-gpu.nix` (info already presented in comment)
7. keep `true` default for `enableUpdates`, but improve comment (see [discussion](https://github.com/NixOS/nixpkgs/pull/480103#discussion_r2701250530))
8. move definitions of `buildFHSEnv` attributes from `let` block to function body - provides cleaner scope and simpler file structure after changes 1, 2, 3
9. clarify comment at `extraPreBwrapCmds` definition

Summary of earlier changes:
- add `enableUpdates` flag to allow for build without self-updates (from @sheepforce )
- drop `libtensorflow-bin`, define `libtensorflow-gpu` derivation locally in `pixinsight` (from @mweinelt & @Atemu )
