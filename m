From: "patrickelectric" <patrickelectric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mavlink2rest: init at 1.1.1
Date: Tue, 10 Nov 2026 14:12:14 +0000
Message-ID: <583736.rc4525871846@nixpkgs.nixlore.dev>
In-Reply-To: <583736.rc4517555450@nixpkgs.nixlore.dev>
References: <583736@nixpkgs.nixlore.dev> <583736.rc4517555450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583736#discussion_r4525871846
X-GitHub-Login: patrickelectric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mavlink2rest/package.nix b/pkgs/by-name/ma/mavlink2rest/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  versionCheckHook,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "mavlink2rest";
> +  version = "1.1.1";
> +
> +  # Source builds need HTML and JS assets bundled at build time.

There are a couple of problems here.
- the project does not have a lock file
- the HTML and friends are download by build.rs as dependency files and included in the binary itself. Of course, that is doable with a fetch / hash and changes in the build.rs file to accept local files. 
- such support would require multiple changes in mavlink2rest.
