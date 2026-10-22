From: "joshzcold" <joshzcold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riptide: init at 0.6.0
Date: Thu, 22 Oct 2026 17:14:15 +0000
Message-ID: <576938.rc4351301380@nixpkgs.nixlore.dev>
In-Reply-To: <576938.rc4341080004@nixpkgs.nixlore.dev>
References: <576938@nixpkgs.nixlore.dev> <576938.rc4341080004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576938#discussion_r4351301380
X-GitHub-Login: joshzcold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/riptide/package.nix b/pkgs/by-name/ri/riptide/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +  cefSha1 = "9794ecf85ccd4dfcca42bfaac7a7666004f051e8";
> +  cef =
> +    (cef-binary.override {
> +      version = cefVersion;
> +      gitRevision = cefGitRevision;
> +      chromiumVersion = cefChromiumVersion;
> +      srcHashes.x86_64-linux = "sha256-zYnjZgVdRBKUL6JTNKn8mKW2n/Wwq/YgnJTi2eOABaI=";
> +    }).overrideAttrs

@RossSmyth  Sorry this PR got closed and I will have to re-open a new one.

To answer your question, I have a plan. 
Keeping up with chromium versions is a main theme of this application and part of the responsibility I want to take on as its maintainer.

I have a scheduled workflow to auto detect and create PRs that bump CEF versions that come with new chromium binaries.

https://github.com/joshzcold/riptide/blob/305b6f62d685989dfb2858ff340168b345a90818/.github/workflows/cef-update.yml#L17
