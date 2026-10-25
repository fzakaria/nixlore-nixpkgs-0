From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Sun, 25 Oct 2026 09:44:51 +0000
Message-ID: <535735.c6396101489@nixpkgs.nixlore.dev>
In-Reply-To: <535735@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#issuecomment-6396101489
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just worth noting that LD_AUDIT has the same caveats as LD_PRELOAD, could cause breakages because of the glibc version mismatch (extremely typical, that https://github.com/blitz/nix-ld-cache-lookup plugin mentions it in the readme), and will be ignored by suid executables, and as such isn't really viable to be the default.

Another alternative  to test it would be to provide patched glibc but as another package like `glibc-with-dso-cache`, and to use `system.replaceDependencies` to replace real glibc, that should work too for testing without having to wait for a full system rebuild.
(offtopic, but ideally we would do the same with custom system memory allocators, they are currently specified as LD_PRELOAD and it causes a lot of problems, some programs crash because of that, they too should be patched into the glibc or be loaded through an LD_AUDIT plugin)
