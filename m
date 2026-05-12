From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libressl: add 4.3.1, remove unsupported 4.1.2, add myself as maintainer
Date: Tue, 12 May 2026 18:49:00 +0000
Message-ID: <515600.c4433705448@nixpkgs.nixlore.dev>
In-Reply-To: <515600@nixpkgs.nixlore.dev>
References: <515600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515600#issuecomment-4433705448
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has fixed it very quickly. I pulled in the change as a patch here, and I added an additional check in `preCheck` to catch this early next time (because executable stack does not cause the build to fail, or even prevent the binary from running unless you explicitly disallow it). I also confirmed that this check works by disabling the patch. I also confirmed that the resulting libcrypto works with Nginx running under systemd with `MemoryDenyWriteExecute=true` (which it previously failed).

If upstream releases 4.3.2 before this PR lands in Nixpkgs I’ll update the PR and we can drop the patch again.
