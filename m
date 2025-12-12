From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: boost187 -> boost189
Date: Fri, 12 Dec 2025 12:52:42 +0000
Message-ID: <460515.c3646366349@nixpkgs.nixlore.dev>
In-Reply-To: <460515@nixpkgs.nixlore.dev>
References: <460515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460515#issuecomment-3646366349
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the graph... Its hard, because my tool doesn't list "occluded" dependencies, so big-impact things will hide smaller packages which pull in boost if they already (indirectly) depend on the big thing.

`sourceHighlight` is that big thing here, and it messes with everything.
I say you build `gdb` (via `sourceHighlight`), `systemd` (generally good if it works, also `sourceHighlight`) and `opencv` (computer graphics/engineering stuff is wildly finnicky with these things) and that should catch *most* of the fallout.

There is more in the trees, such as `arrowcpp` and `meson`, but those are in the tree towards opencv and systemd respectively, no need to build those explicitly.

(edited for extra info)
