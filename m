From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems.equals: only filter functions once
Date: Tue, 28 Apr 2026 11:05:53 +0000
Message-ID: <513844.c4334647751@nixpkgs.nixlore.dev>
In-Reply-To: <513844@nixpkgs.nixlore.dev>
References: <513844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513844#issuecomment-4334647751
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context, most `equals` usages are really supposed to mean "`buildPlatform` can run `hostPlatform` executables", which should be about as quick to evaluate normally, but that's many behavioral changes that may result in, for example, more tests being run, and therefore includes some mass rebuilds.

I'm not sure that working around this tech debt is the "right" thing to do, but I don't oppose a quick performance win when it's this significant.
