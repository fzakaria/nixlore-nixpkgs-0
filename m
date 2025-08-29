From: "0xzer0x" <0xzer0x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go-pray: init at 0.1.13
Date: Fri, 29 Aug 2025 19:11:24 +0000
Message-ID: <438249.rc2310903128@nixpkgs.nixlore.dev>
In-Reply-To: <438249.rc2310876908@nixpkgs.nixlore.dev>
References: <438249@nixpkgs.nixlore.dev> <438249.rc2310876908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438249#discussion_r2310903128
X-GitHub-Login: 0xzer0x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-pray/package.nix b/pkgs/by-name/go/go-pray/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "0xzer0x";
> +    repo = "go-pray";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-wwTAwiO1XONxd6NPXKjzu5B7R211xAgBGPPAvQwOp8I=";
> +    # NOTE: Required for setting version commit and build time
> +    leaveDotGit = true;

Needed for `version` sub-command in upstream package, so added value is consistent behavior across different distributions of the same program. It can be left empty if necessary, but it would be inconvenient.
