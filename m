From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream: run the pytest suite as a NixOS VM test
Date: Fri, 02 Oct 2026 22:30:19 +0000
Message-ID: <567691.c5962491180@nixpkgs.nixlore.dev>
In-Reply-To: <567691@nixpkgs.nixlore.dev>
References: <567691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567691#issuecomment-5962491180
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao Unfortunately, even from my time using BuildStream in freedesktop-sdk and internally at work, the test suite has always been slow. I believe there's work to improve this, or at least run in parallel, but the main causes are the intense CAS tests, element tests, and by a large margin, the sheer amount of 'little tests' such as assertions, etc.

It really depends on the host its running on. If its going to hold up Hydra/Nixpkgs CI, we could disable the tests, but I'd rather work with upstream to maximize efficiency.
