From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NASM gets pulled into builds even when not targeting x86
Date: Wed, 02 Dec 2026 13:43:03 +0000
Message-ID: <595230.c7347332746@nixpkgs.nixlore.dev>
In-Reply-To: <595230@nixpkgs.nixlore.dev>
References: <595230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595230#issuecomment-7347332746
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> End goal should be to mark it as only supporting `targetPlatform.isx86`.

I'm not against that, but as-is that'll break `tiny8086`, which has an IMO valid reason for pulling in NASM:

> `tiny8086` uses it for assembling a custom BIOS that it - an 8086 emulator - will use

I'd already be fine with just pulling it out of paths that cause staging rebuilds. There's no excuse for it causing world rebuilds for non-x86 platforms.
