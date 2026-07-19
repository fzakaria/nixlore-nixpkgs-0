From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/immichframe: harden and fix tests
Date: Sun, 19 Jul 2026 02:38:14 +0000
Message-ID: <540256.c5013855428@nixpkgs.nixlore.dev>
In-Reply-To: <540256@nixpkgs.nixlore.dev>
References: <540256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540256#issuecomment-5013855428
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was actually able to reproduce this (partially... saw things taking forever and looked like they were timing out) on a slower machine than my usual. Fix is setting virtualisation.cores to something higher than 1 and mildly increasing RAM (as the immich test does), since immich has a lot that it tries to do, which ends up being heavy for a single core.

Fixed in #543394
