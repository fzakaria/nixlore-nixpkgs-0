From: "kataokatsuki" <kataokatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: call configure.py directly
Date: Mon, 27 Jul 2026 03:17:52 +0000
Message-ID: <536002.c5086923100@nixpkgs.nixlore.dev>
In-Reply-To: <536002@nixpkgs.nixlore.dev>
References: <536002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536002#issuecomment-5086923100
X-GitHub-Login: kataokatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for catching this, and sorry for the slow reply — I only saw the report
today.

You are right: `python.interpreter` is the hostPlatform interpreter, so the
absolute path I introduced cannot be executed on the build platform. I did not
consider the cross-compilation case when I made this change.

Fix in #546154, with the details in #543641. Stable 26.05 is affected as
well through the backport in #536227, so it will need the same backport.
