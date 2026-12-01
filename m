From: "jasonfen" <jasonfen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-space-program: 0.70.0 -> 0.71.0
Date: Tue, 01 Dec 2026 15:34:51 +0000
Message-ID: <595585.c7316155138@nixpkgs.nixlore.dev>
In-Reply-To: <595585@nixpkgs.nixlore.dev>
References: <595585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595585#issuecomment-7316155138
X-GitHub-Login: jasonfen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for flagging this. `internal/sim` runs serially and sits right at Go's 10 min default on Hydra. The next release, 0.72.0, gates its slow tests behind `-short` (jasonfen/terminal-space-program#1061), which cuts that package from about 220 s to 40 s locally. The 0.72.0 bump will add `checkFlags = [ "-short" ];`. It should be out in a day or so.
