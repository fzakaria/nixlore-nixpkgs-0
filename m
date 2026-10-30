From: "pinarruiz" <pinarruiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.semgrep: fix `semgrep-core` patchelf and pin mcp
Date: Fri, 30 Oct 2026 15:46:28 +0000
Message-ID: <580821.c6526934214@nixpkgs.nixlore.dev>
In-Reply-To: <580821@nixpkgs.nixlore.dev>
References: <580821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580821#issuecomment-6526934214
X-GitHub-Login: pinarruiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @ambroisie,

The issue is that when patchelf reads the file, it keeps it in memory as an "original", and the two operations happen over this original in memory copy, so the layout shift that will happens with `--set-rpath` makes the sendond `--set-interpreter'' overlap,  or at least that's my understanding hehe
