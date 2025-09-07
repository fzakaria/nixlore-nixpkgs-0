From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: setting NIX_DEBUG breaks RUNPATH of resulting binaries
Date: Sun, 07 Sep 2025 18:38:26 +0000
Message-ID: <434096.c3263963301@nixpkgs.nixlore.dev>
In-Reply-To: <434096@nixpkgs.nixlore.dev>
References: <434096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434096#issuecomment-3263963301
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few weeks ago, @elliotberman and I narrowed it down to a difference in the install phase, where the generated list of CMake installations commands includes a change RPATH command which basically removes every library we’d need. Not sure what’s causing that.
