From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.NetSSLeay: patch for split OpenSSL outputs
Date: Thu, 11 Sep 2025 19:56:01 +0000
Message-ID: <442074.c3282432892@nixpkgs.nixlore.dev>
In-Reply-To: <442074@nixpkgs.nixlore.dev>
References: <442074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442074#issuecomment-3282432892
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep.

I wouldn’t expect a difference on Linux, where the sandbox fixes the build directory at `/build`. I don’t know whether or not there is already a `/build` run path reference in there; if there is, that’s not ideal already. But it’s possible `ExtUtils::MakeMaker` may inject paths differently depending on platform.

In any case, I think this patch is comparably clean to what was being done before, and does at least fix the reproducibility issue on Darwin.
