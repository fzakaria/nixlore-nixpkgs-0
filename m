From: "mm1995tk" <mm1995tk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dalfox: build with rustPlatform
Date: Tue, 30 Jun 2026 14:46:10 +0000
Message-ID: <537065.c4844740844@nixpkgs.nixlore.dev>
In-Reply-To: <537065@nixpkgs.nixlore.dev>
References: <537065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537065#issuecomment-4844740844
X-GitHub-Login: mm1995tk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, and I'm sorry — that claim was misleading. I did build on x86_64-linux and run result/bin/dalfox --version → dalfox 3.1.2 with cargo test passing, but the builder is a nested container where the sandbox's network isolation isn't actually enforced (sandbox-fallback = true; I confirmed a build can reach curl https://example.com). So the network tests passed only because they had network.

I should have run nixpkgs-review before calling it verified, and didn't — my mistake. The tests do need network (as the old Go package's doCheck = false already noted), so I've restored it. Thanks for catching it.
