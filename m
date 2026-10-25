From: "Eliot00" <Eliot00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goldfish: init at 18.11.51
Date: Sun, 25 Oct 2026 12:04:43 +0000
Message-ID: <576213.c6397403585@nixpkgs.nixlore.dev>
In-Reply-To: <576213@nixpkgs.nixlore.dev>
References: <576213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576213#issuecomment-6397403585
X-GitHub-Login: Eliot00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the patch isn't actually needed: the root cause is the failed feature detection, and `env.NIX_CFLAGS_COMPILE = "-Wno-overriding-option"` alone builds goldfish on aarch64-darwin, I verified this with both tbox 1.8.2 and current upstream `dev`. So I've dropped `darwin-arm64.patch` from this PR.
