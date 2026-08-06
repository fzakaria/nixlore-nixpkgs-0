From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hayabusa-sec: 3.7.0-unstable-2025-12-02 -> 4.0.0
Date: Thu, 06 Aug 2026 14:15:06 +0000
Message-ID: <549889.rc3729535776@nixpkgs.nixlore.dev>
In-Reply-To: <549889.patch.29664ad739af@nixpkgs.nixlore.dev>
References: <549889@nixpkgs.nixlore.dev> <549889.patch.29664ad739af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549889#discussion_r3729535776
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hayabusa-sec/package.nix b/pkgs/by-name/ha/hayabusa-sec/package.nix
> @@ -31,15 +30,11 @@ rustPlatform.buildRustPackage {
> [...]
>  
>    env.OPENSSL_NO_VENDOR = true;
>  
> -  # Several checks panic
> -  # Skipping individual checks causes failure as `--skip` flags
> -  # end up passed to executing `hayabusa`
> -  # > error: unexpected argument '--skip' found
>    doCheck = false;

`doCheck = false;` is kept but the rationale comment was removed. Please keep a brief explanation (or link to an upstream issue) so future maintainers know why tests are disabled and when it might be safe to re-enable them.
