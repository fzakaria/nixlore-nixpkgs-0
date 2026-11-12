From: "ayjayt" <ayjayt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.{choreographer,kaleido,plotly}: updates
Date: Thu, 12 Nov 2026 03:07:16 +0000
Message-ID: <575385.c6813181017@nixpkgs.nixlore.dev>
In-Reply-To: <575385@nixpkgs.nixlore.dev>
References: <575385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575385#issuecomment-6813181017
X-GitHub-Login: ayjayt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm commenting to subscribe? I'm not very good at github.

I am the lead author of choreographer. Choreographer is essentially a very stripped down lightweight browser driver- 50kb? no testing framework. Just browser control.

Extending it to use Firefox is relatively straightforward IMO. The os-level coms stuff (CLI flags, pipes) are relatively modularized. Chrome Devtools Protocol is only lightly built-in (choreographer understands sessions and message ids). 

Kaleido, on top of choreographer, expects a browser that can load pages, run javascript, and render. Using skia, using cef, etc, all get very difficult very fast if they're lacking any of that. Kaleido also leverages the "browser tab" concept for parallelization of rendering tasks.
