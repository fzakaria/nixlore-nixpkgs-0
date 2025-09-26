From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xeus-cling: mark as working on darwin
Date: Fri, 26 Sep 2025 18:34:17 +0000
Message-ID: <444550.r3273414095@nixpkgs.nixlore.dev>
In-Reply-To: <444550@nixpkgs.nixlore.dev>
References: <444550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444550#pullrequestreview-3273414095
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, but can you drop the redundant change to the `platforms` list?

Note that this fails again on `staging-next` because of the LLVM 21 bump breaking `crc32c` – it looks like we need to devendor `gtest` from that package. We also switched to the Darwin system libc++, so `cling` might need adjusting to not use the LLVM libc++ build. So it will break again soon, unfortunately, but hopefully it can be fixed.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
