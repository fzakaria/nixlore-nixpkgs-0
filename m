From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xla: fix hash
Date: Sun, 10 May 2026 17:14:47 +0000
Message-ID: <517119.c4415869175@nixpkgs.nixlore.dev>
In-Reply-To: <517119@nixpkgs.nixlore.dev>
References: <517119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517119#issuecomment-4415869175
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok the old `sha256-QTUqcP5t...` version of xla.deps has already been garbage collected on my machine and I was not able to figure out a way to recover it. However, in this process I noticed that it seems like the hash has shifted again since this PR was written. I am now getting `sha256-G+EerN1O//+752y1utbg2J6GFtVkH7voRZU++2GxlzE=` instead of the `sha256-LhNFlt64....` in this PR. After diffing the tarballs, I am seeing one differing file: `external/go_sdk/versions.json`.

AFAICT this is bc `go_download_sdk` downloads https://golang.org/dl/?mode=json&include=all to `versions.json` when `sdks` is not specified.

I'm trying to fix now
