From: "spotdemo4" <spotdemo4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gcc-unwrapped: enable static-pie by default for static builds
Date: Mon, 02 Nov 2026 07:29:40 +0000
Message-ID: <515233.c6571590013@nixpkgs.nixlore.dev>
In-Reply-To: <515233@nixpkgs.nixlore.dev>
References: <515233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515233#issuecomment-6571590013
X-GitHub-Login: spotdemo4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MinGW and Cygwin don't implement `-static-pie` in their GCC link specs (only the ELF targets do), so on those targets the spec would strip `-static` and the `-static-pie` that replaces it is silently ignored. Static links would quietly become dynamic. Filtering them out of `enableDefaultStaticPie` (e.g. `enableDefaultPie && targetPlatform.isElf`) would avoid that without changing the existing toolchains; removing them from `canReloc` would also work but drops `--enable-default-pie` from the regular MinGW gcc.
