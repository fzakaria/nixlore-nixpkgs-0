From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemon-graph: fix build with C++20
Date: Thu, 01 Oct 2026 10:38:06 +0000
Message-ID: <568934.c5929660744@nixpkgs.nixlore.dev>
In-Reply-To: <568934@nixpkgs.nixlore.dev>
References: <568934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568934#issuecomment-5929660744
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All build failures are due to preexisting problems:

- openroad (linux): now builds, but a test segfaults on a boost::json UB that gcc 16 exposes (https://github.com/boostorg/json/issues/1157)
- openroad (darwin): unrelated configure failure, already failing on Hydra since 2026-09-22.
- librelane: fails through openroad, and through verilator until #568935 lands.
