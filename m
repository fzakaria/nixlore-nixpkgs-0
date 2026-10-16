From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.vectorchord: fix forced system libraries
Date: Fri, 16 Oct 2026 14:09:17 +0000
Message-ID: <574739.c6217314052@nixpkgs.nixlore.dev>
In-Reply-To: <574739@nixpkgs.nixlore.dev>
References: <574739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574739#issuecomment-6217314052
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diffoscope says the package before and after this patch is exactly the same 🤔 

Yeah to see any difference in the output you need to rebase this onto staging. It's just easier to merge fixes into master most of the time since master is merged to staging every few hours.

> https://docs.rs/crate/libsqlite3-sys/0.38.2 says the "bundled" feature, which vectorchord is using, forces the vendored sqlite version to be built

If you see the linked issue, staging has a PR which forces several libraries to be built from source. This package failed to build when I rebuilt my server with staging. This patch fixes it.
