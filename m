From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zlib: simplify arguments & explain --shared & --static
Date: Sun, 15 Feb 2026 18:33:22 +0000
Message-ID: <490608.c3904963243@nixpkgs.nixlore.dev>
In-Reply-To: <490608@nixpkgs.nixlore.dev>
References: <490608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490608#issuecomment-3904963243
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff looks ok, no relevant changes to the zlib outputs as far as I can tell. Making it explicit that `shared = true, static = false` is impossible makes sense.

With the reduced scope we don't need to wait for https://github.com/NixOS/nixpkgs/pull/490616 and https://github.com/NixOS/nixpkgs/pull/490615 to merge this. Though, it would be nice to wait for https://github.com/NixOS/nixpkgs/pull/490607 to avoid merge conflicts between `staging` and `staging-next`.

I've also noticed that `zlib` recently added `--disable-shared` as an alias to `--static` in https://github.com/madler/zlib/commit/09f8d2b40e1b9ad99a3adc5ef598d2d14cb8e8a6 which makes the flag behavior much less confusing.
