From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcap_ng: 0.8.5 -> 0.9
Date: Sat, 17 Jan 2026 12:51:34 +0000
Message-ID: <480926.r3673999607@nixpkgs.nixlore.dev>
In-Reply-To: <480926@nixpkgs.nixlore.dev>
References: <480926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480926#pullrequestreview-3673999607
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Reading the change log, this release includes capability auditing tool and python things. We do not build python, so those can be ignored. I do wonder though: `--enable-cap-audit` *may* be interesting, the tool does sound useful. However, we can't do that in default `libcap_ng` because `configure: error: cap-audit requires clang, bpftool, libbpf, and libaudit` and at least `libaudit` requires `libcap_ng` and would inf-rec. So enabling `cap-audit` would be a non-default thing in an override interface.

Seeing as neither Python nor `cap-audit` is enabled, this update is basically a no-op. I don't see any issues here, so if you do not want to bother with `cap-audit` immediately then let me know and i'll just merge. Thank you!

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
