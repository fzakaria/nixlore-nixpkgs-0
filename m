From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curlMinimal: disable some optional dependencies
Date: Tue, 18 Aug 2026 18:02:41 +0000
Message-ID: <553976.c5332109490@nixpkgs.nixlore.dev>
In-Reply-To: <553976@nixpkgs.nixlore.dev>
References: <553976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553976#issuecomment-5332109490
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've split it into separate commits in case that helps future bisecting.

> Regarding http2 I am not sure if we should turn that off. It could well be that we find some server or CDN offering that does not support HTTP 1.1.

A server not offering HTTP 1.1 fallback has to be a rare thing, but sure let's be cautious. I've removed it from this PR.

> Also I am not sure how big the slowdown will be.

I'd be surprised if we were able to see the difference, IIUC most of the speed improvements of h2 are for web browsers, which can make lots of parallel requests to the same server. For Nix usage, I expect it to be tiny – but also wouldn't know how to measure it.
