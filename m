From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wesnoth: simplified wrapping
Date: Tue, 19 May 2026 14:19:49 +0000
Message-ID: <521733.c4488694640@nixpkgs.nixlore.dev>
In-Reply-To: <521733@nixpkgs.nixlore.dev>
References: <521733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521733#issuecomment-4488694640
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your original PR wouldn't even have evaluated, as was pointed out by mdaniels already, which made me highly doubtful you tested it before opening the PR.

I have now built the PR, and indeed, the binary wrapper appears sufficient as it does not change the argv0 path by default and thus allows app bundle detection.
A symlink does not work, as argv0 points to the symlink location (which was the reason we went with the `open` script originally).

I wonder if this generally applies for all Cocoa app bundle lookup functions, if so there are a few other places where we can replace similar scripts with a binary wrapper instead. Nice catch, and I apologize for my allegations.
