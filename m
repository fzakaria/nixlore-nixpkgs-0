From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-bin: Malformed signature in the wrapper causes a SIGKILL instantly
Date: Sat, 21 Nov 2026 23:15:11 +0000
Message-ID: <583738.c7070748588@nixpkgs.nixlore.dev>
In-Reply-To: <583738@nixpkgs.nixlore.dev>
References: <583738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583738#issuecomment-7070748588
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is happening because they added a new entry in their Mach-O header that is unknown to LLVM. They patch their LLVM to handle it: https://github.com/mozilla-firefox/firefox/commit/1553fae0ec50872409a42b1bd14589a1f0f9a7a3 but we lack the patch. The patch was not sent to LLVM upstream.

We can either handle it for firefox, or send it to LLVM upstream (and then backport in nixpkgs), or perhaps both...
