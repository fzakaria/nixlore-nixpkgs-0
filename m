From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cachix on darwin
Date: Fri, 21 Nov 2025 23:51:00 +0000
Message-ID: <461651.c3565020222@nixpkgs.nixlore.dev>
In-Reply-To: <461651@nixpkgs.nixlore.dev>
References: <461651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461651#issuecomment-3565020222
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neither cachix nor hci need a fancy solution because these native libs aren't actually *used* in TemplateHaskell.
So we don't need to risk any significant divergence with upstream to make this work; the workaround is simple and has no effect on other packages.

I've opened https://github.com/NixOS/nixpkgs/pull/463879 to fix the `hercules-ci-agent` build. It gets the job done and I hope it's acceptable.
