From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jupyter-server: disable failing test on aarch64-linux
Date: Sat, 26 Sep 2026 01:52:02 +0000
Message-ID: <557936.c5842136029@nixpkgs.nixlore.dev>
In-Reply-To: <557936@nixpkgs.nixlore.dev>
References: <557936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557936#issuecomment-5842136029
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar failure building locally. Fails building via `nixpkgs-review` with higher probability and succeeds building alone via `nix-build`. Issue seems good enough documentation given hydra seems to dodge this bullet.

For reference: https://github.com/jupyter-server/jupyter_server/blob/main/tests/services/contents/test_manager.py#L1114 and https://github.com/jupyter-server/jupyter_server/pull/1594. Test creates a file, manually edits that original files atime/mtime, edits and saves a new version of the file, and compares the timestamps of the two. The ~luck is assuming the two file writes don't get batched/delayed in anyway.
