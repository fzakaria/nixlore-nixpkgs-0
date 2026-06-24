From: "VarNepvius" <VarNepvius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] oxygenfonts: Include missing Oxygen Sans font files and migrate to installFonts
Date: Wed, 24 Jun 2026 08:51:33 +0000
Message-ID: <512963.c4787513028@nixpkgs.nixlore.dev>
In-Reply-To: <512963@nixpkgs.nixlore.dev>
References: <512963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512963#issuecomment-4787513028
X-GitHub-Login: VarNepvius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient Okay, i have had a look at `installFonts` and see your point now: it would fix the bug this PR addresses by itself.

It is not quite that simple though. The `installFonts` hook simply finds all font files in the source directory and copies them to the output. The source repository contains a number of font files, that we don't want to include. In particular, it contains two versions of Oxygen Sans that conflict and would cause the build to break, so those have to be deleted in an earlier phase. But there are also other files, that we might not want to include (the ones in the `src` directories; i am not sure if those should be included in the package or not).

I will do some testing the next days and report back when i know more.
