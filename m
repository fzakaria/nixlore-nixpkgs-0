From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splice: inherit commonly used functions to global scope
Date: Tue, 01 Dec 2026 15:40:46 +0000
Message-ID: <587900.c7316323267@nixpkgs.nixlore.dev>
In-Reply-To: <587900@nixpkgs.nixlore.dev>
References: <587900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587900#issuecomment-7316323267
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Realized why this might have been a regression for some stats. We should inherit these variables _before_ taking `pkgs` and `actuallySplice`, and make sure that the file is only imported once with `lib` in other locations. Then we can ensure the variables aren't inherited a bunch of times.
