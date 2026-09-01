From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `mkLibretroCore`: make `retroarch` dependency optional
Date: Tue, 01 Sep 2026 12:38:03 +0000
Message-ID: <527255.c5494059036@nixpkgs.nixlore.dev>
In-Reply-To: <527255@nixpkgs.nixlore.dev>
References: <527255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527255#issuecomment-5494059036
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I swap the order of `outputs` then it works, so clearly it's taking `mainProgram` as relative to the first output. I couldn't find any documentation or examples where `mainProgram` pointed to a specific output, and replacing `!out` with `!bin` made Nix complain. (Replacing `!lib` with `!out` created a circular reference?) I could always keep it in one output, and have the flag only control whether the wrapper is created.
