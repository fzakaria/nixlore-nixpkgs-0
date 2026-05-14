From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pi-coding-agent: remove vendored Linux binaries on Darwin
Date: Thu, 14 May 2026 00:51:41 +0000
Message-ID: <515817.c4446372590@nixpkgs.nixlore.dev>
In-Reply-To: <515817@nixpkgs.nixlore.dev>
References: <515817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515817#issuecomment-4446372590
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, seems like another PR already got merged for the update...

> We're already on 0.73.0 in the latest master. I'm not sure what the problem is with koffi, can you elaborate and perhaps do that fix in a separate PR?

The issue is that some npm dependencies vendor native binaries for platforms other than the current host

On Darwin those Linux binaries are not usable, but they still end up in `$out`. During fixup, `audit-tmpdir` scans ELF files in the output and tries to inspect their RPATHs with `patchelf`. Since `patchelf` is not part of the Darwin stdenv, this produces `patchelf: command not found` noise during the build

This just to avoid shipping irrelevant binaries and prevents the Darwin audit hook from trying to process them
