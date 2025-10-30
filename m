From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librechat: 0.7.8 -> 0.7.9
Date: Thu, 30 Oct 2025 15:50:34 +0000
Message-ID: <456966.c3468708036@nixpkgs.nixlore.dev>
In-Reply-To: <456966@nixpkgs.nixlore.dev>
References: <456966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456966#issuecomment-3468708036
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the dependency `mongodb-memory-server` is trying to download a binary. If the sandbox was on it'd block it and fail out early.
https://typegoose.github.io/mongodb-memory-server/docs/api/config-options/#runtime_download

We should probably add `env.MONGOMS_RUNTIME_DOWNLOAD = "false";`
We might also need to skip some tests
