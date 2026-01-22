From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: allow configuring gmp when cross compiling
Date: Thu, 22 Jan 2026 21:42:54 +0000
Message-ID: <481162.c3786852206@nixpkgs.nixlore.dev>
In-Reply-To: <481162@nixpkgs.nixlore.dev>
References: <481162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481162#issuecomment-3786852206
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we're ok with gmp on static builds, how about leaving the default unchanged (maybe flatten into `||` list) and going back to
```diff
- ++ lib.optionals (targetPlatform == hostPlatform && !enableNativeBignum) [
+ ++ lib.optionals (!enableNativeBignum)
```
