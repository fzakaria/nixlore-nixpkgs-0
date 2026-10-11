From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri-taskbar: init at 0.4.0+niri.25.11
Date: Sun, 11 Oct 2026 12:37:12 +0000
Message-ID: <465614.c6109093668@nixpkgs.nixlore.dev>
In-Reply-To: <465614@nixpkgs.nixlore.dev>
References: <465614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465614#issuecomment-6109093668
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status note before requesting a merge:

The packaged version (`0.4.0+niri.25.11`) crashes immediately against niri 26.04, which is what nixpkgs now ships — reported upstream in LawnGnome/niri-taskbar#36 and LawnGnome/niri-taskbar#39. Root cause: the taskbar deserializes niri's IPC event stream with a version-pinned `niri-ipc` 25.11, and niri 26.04 emits a new event (`CastsChanged`) that serde can't deserialize.

An upstream fix is pending — LawnGnome/niri-taskbar#34, a `niri-ipc` 26.4 bump, no code changes — but the upstream repo has been quiet since December. Plan: wait a few weeks for a tagged release and bump this PR to it; if nothing moves, I'll carry the patch directly. Happy to carry it right away instead if reviewers prefer.

Holding off on the merge request until then — thanks both for the reviews so far!
