From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet-sdk-setup-hook: fix case where ln fails because file exists
Date: Mon, 29 Sep 2025 14:21:58 +0000
Message-ID: <446541.c3347265695@nixpkgs.nixlore.dev>
In-Reply-To: <446541@nixpkgs.nixlore.dev>
References: <446541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446541#issuecomment-3347265695
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Am I doing something wrong?

Not exactly.  It sounds like we could probably improve the documentation of `nuget-to-json`.  The problem is you're running a restore in an environment where the SDK packages are not available.

Is it possible for you to run the `fetch-deps` script on the derivation?  Something like `$(nix-build -A [package].fetch-deps)`
