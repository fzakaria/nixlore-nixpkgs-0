From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] super-productivity: 20.0.0 -> 20.1.0
Date: Mon, 23 Nov 2026 07:05:04 +0000
Message-ID: <591637.c7093967017@nixpkgs.nixlore.dev>
In-Reply-To: <591637@nixpkgs.nixlore.dev>
References: <591637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591637#issuecomment-7093967017
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don’t understand the tmp cache change since we already deleted the cache dir on every iteration of the loop. Can you help me understand that?

@tebriel on darwin, nix doesn't isolate `/tmp` using bind mounts as it does on Linux, so a hardcoded `/tmp/cache` can conflict with files from other processes when the directory is accessible. Using `mktemp -d` ensures that each iteration uses a fresh, unique cache directory
