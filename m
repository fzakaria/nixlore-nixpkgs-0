From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] minimal-bootstrap: prune unused configure flags
Date: Sun, 10 May 2026 17:00:11 +0000
Message-ID: <517368.c4415838487@nixpkgs.nixlore.dev>
In-Reply-To: <517368@nixpkgs.nixlore.dev>
References: <517368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517368#issuecomment-4415838487
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Gskartwii I did a sweap for host x target x {O1, O2, O3}. Host O1 and CFLAGS_FOR_TARGET=-O0 was the cheapest combination that still worked. It's because the compiler itself benefits from optimization but the libraries it builds gets consumed as link inputs and get rebuilt at each stage anyway, it's not the hot path.
