From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: 2.52.6 -> 2.54.0
Date: Mon, 28 Sep 2026 09:11:14 +0000
Message-ID: <567572.r5336343483@nixpkgs.nixlore.dev>
In-Reply-To: <567572@nixpkgs.nixlore.dev>
References: <567572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567572#pullrequestreview-5336343483
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Skimmed through cmake changes in the upstream diff, looks okay.

Interesting lines from upstream changelogs:

- https://webkitgtk.org/2026/04/17/webkitgtk2.53.1-released.html
  - cairo support removal
  - PGO support – me and @thunze decided to skip it for now
- https://webkitgtk.org/2026/05/06/webkitgtk2.53.2-released.html
- https://webkitgtk.org/2026/05/28/webkitgtk2.53.3-released.html
  - Support time zone change notifications on linux. – Appears to be done using D-Bus
- https://webkitgtk.org/2026/06/23/webkitgtk2.53.4-released.html
- https://webkitgtk.org/2026/08/07/webkitgtk2.53.90-released.html
- https://webkitgtk.org/2026/08/21/webkitgtk2.53.91-released.html
- https://webkitgtk.org/2026/09/02/webkitgtk2.53.92-released.html
  - Fix the build with USE_SPIEL=ON. – we do not currently use that 
- https://webkitgtk.org/2026/09/16/webkitgtk2.54.0-released.html
- https://webkitgtk.org/2026/09/16/webkitgtk-2.54-highlights.html


I wonder if we can drop cairo now. Would be interesting to try to build `webkitgtk_6_0` with `cairo` removed, and compare it to `HEAD^` . IIRC it would fail during `configurePhase` without `cairo` but not sure.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
