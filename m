From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: 3.25.1 -> 3.26.0
Date: Mon, 03 Nov 2025 17:04:49 +0000
Message-ID: <455460.c3481588710@nixpkgs.nixlore.dev>
In-Reply-To: <455460@nixpkgs.nixlore.dev>
References: <455460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455460#issuecomment-3481588710
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could do what i did in audit:
https://github.com/NixOS/nixpkgs/blob/c27eab6a2083488414ec0912a887f11118551d85/pkgs/by-name/au/audit/package.nix#L155-L156

Just be careful: github CI will eval with `allowVariants = false`, so you need to default `pkgsMusl ? {}` at the top and use a `or null` in the passthru test.
