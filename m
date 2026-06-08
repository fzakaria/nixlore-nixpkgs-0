From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 22:13:05 +0000
Message-ID: <525997.rc3376659422@nixpkgs.nixlore.dev>
In-Reply-To: <525997.r4453787385@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.r4453787385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3376659422
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prototools/src.nix b/pkgs/by-name/pr/prototools/src.nix
> @@ -0,0 +1,10 @@
> [...]
> +}:
> +
> +fetchFromGitHub {
> +  owner = "ThalesGroup";
> +  repo = "prototools";
> +  tag = "prototext-v0.2.0";
> +  hash = "sha256-atZa25hjH9YE2nkEdZxleH4i+/ETE476TLOvQsm2wos=";
> +}

`fetchFromGitHub` in Nixpkgs expects `rev`, not `tag`. Using `tag = ...` will fail with an unexpected-argument error (or be ignored depending on the function signature). Replace `tag` with `rev` (commonly `rev = \"refs/tags/prototext-v0.2.0\";` or `rev = \"prototext-v0.2.0\";`).
