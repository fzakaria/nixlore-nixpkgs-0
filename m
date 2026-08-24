From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/asusd: restore declarative configs on restart
Date: Mon, 24 Aug 2026 21:35:45 +0000
Message-ID: <548037.c5401674889@nixpkgs.nixlore.dev>
In-Reply-To: <548037@nixpkgs.nixlore.dev>
References: <548037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548037#issuecomment-5401674889
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good call. I added `services.asusd.restoreConfigs`, defaulting to `true`; setting it to `false` now preserves runtime edits across service restarts, while declared source changes still restart the service. `nixosTests.asusd` covers both modes and passes on [x86_64-linux](https://github.com/caniko/nixpkgs-review-gha/actions/runs/32779613318).
