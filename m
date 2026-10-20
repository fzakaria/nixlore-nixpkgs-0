From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-ge-bin: GE-Proton11-7 -> GE-Proton11-11
Date: Tue, 20 Oct 2026 14:05:45 +0000
Message-ID: <575986.c6292750570@nixpkgs.nixlore.dev>
In-Reply-To: <575986@nixpkgs.nixlore.dev>
References: <575986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575986#issuecomment-6292750570
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result (retarget to GE-Proton11-11)

Re-ran locally (`nixpkgs-review pr 575986 --no-shell`) on `x86_64-linux` at head 07e0ec92ad664408233cb0ea74dbdd565c587f66 / merge d975cbafd507d5a8bb7f86526945aaf0c22a8897:

| Command | Result |
|---|---|
| `nixpkgs-review pr 575986` | 1 package built: `proton-ge-bin` |

The built `steamcompattool` output's `version` file reads `1792432585 GE-Proton11-11`, and the x86_64 `fetchzip` hash in this revision (`sha256-3tVgf83IkteFtVo/bHd4yG1xCtPeuW8FXaTrHOLjvKQ=`) matches the hash I computed independently from the upstream `GE-Proton11-11-x86_64.tar.gz` release asset yesterday — so the retarget is verified end to end.

Retargeting to 11-11 is the right call: it is a hotfix over 11-10 that fixes real 11-10/11-8 regressions (MPEG-1/DirectShow video freeze, upside-down MPEG-1, heap corruption on scaled video frames, and the EAC "Violation 8" Star Citizen/Hunt: Showdown breakage since 11-7 caused by vkd3d-proton's parent-image mapping). Nothing in the 11-10 → 11-11 diff touches `proton`'s controller/SDL handling (still 6 `SDL_GAMECONTROLLER_IGNORE_DEVICES` references, unchanged), so it stays safe for the Steam-input setups that depend on the current behavior.

LGTM.
