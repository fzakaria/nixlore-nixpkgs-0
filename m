From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubyz: init at 0.4.2
Date: Fri, 31 Jul 2026 16:20:37 +0000
Message-ID: <455683.r4830266597@nixpkgs.nixlore.dev>
In-Reply-To: <455683@nixpkgs.nixlore.dev>
References: <455683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455683#pullrequestreview-4830266597
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other than the outdated comment, the diff generally looks good, though I can't test at the moment because I don't have access to x86_64-linux machine.

> I believe apple doesn't support Vulkan natively, not sure if i can do anything about that

I get that on Asahi Linux which does support Vulkan. The error message suggests to me non-vulkan related problem so it may be just broken for aarch64 generally since AFAIK zig's output for that arch is not yet mature. We can add `broken = stdenv.hostPlatform.isAarch64;` to the meta for the time being.
