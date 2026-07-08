From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: don't strip upstream binaries on darwin
Date: Wed, 08 Jul 2026 03:52:43 +0000
Message-ID: <528893.c4911213755@nixpkgs.nixlore.dev>
In-Reply-To: <528893@nixpkgs.nixlore.dev>
References: <528893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528893#issuecomment-4911213755
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bug in llvm-strip mishandling .ico and .cur files as COFF binaries. Probably something we should follow up on with LLVM project. In the meantime...

The strip hook allows to exclude some files from stripping via `stripExclude = [ "*.ico" ];`. I'd like to make it the [default](https://github.com/NixOS/nixpkgs/pull/539458) on darwin but it's staging material; in the meantime you should be able to set it for just this derivation. WDYT?
