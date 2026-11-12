From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.uv-dynamic-versioning if Git has `withBreakingChanges = true`
Date: Thu, 12 Nov 2026 14:01:54 +0000
Message-ID: <587100.c6825704352@nixpkgs.nixlore.dev>
In-Reply-To: <587100@nixpkgs.nixlore.dev>
References: <587100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587100#issuecomment-6825704352
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workaround I've posted above only works because the source is a fixed output derivation that had already been fetched, but `fetchgit` is also broken when Git has breaking changes enabled. That's covered at #571319.

The right fix here is going to depend on the outcome of the discussion I've started in <https://github.com/NixOS/nixpkgs/issues/571319#issuecomment-6825530595>: currently this package depends on the `.git` directory being present in the source derivation, but possible outcomes from that discussion include the contents of the `.git` directory changing, or `fetchgit` unconditionally deleting that directory before the build completes.
