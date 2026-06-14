From: "pope" <pope@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-cli: fix command sandbox on Linux
Date: Sun, 14 Jun 2026 00:39:48 +0000
Message-ID: <526033.c4700244097@nixpkgs.nixlore.dev>
In-Reply-To: <526033@nixpkgs.nixlore.dev>
References: <526033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526033#issuecomment-4700244097
X-GitHub-Login: pope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahhh. Gotcha. Thanks. I'm seeing what you mean, especially around symlinks. So maybe the way I needed to think about it is that "$PATH" is a hack just to make `/nix/store` accessible so that tools actually in `$PATH` are able to be executed. And it's not about exposing these as something in the `$PATH` where it `agy` might use some random executable.

I appreciate the clarity. Also, I did test before and after and confirmed what you noted. Without /nix/store, `agy` bypassed the sandbox and found my real hostname. With /nix/store, `agy` saw the hostname as `sandbox`.
