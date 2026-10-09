From: "code-asher" <code-asher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-server: 4.134.0 -> 4.140.0
Date: Fri, 09 Oct 2026 23:29:17 +0000
Message-ID: <570037.rc4235380151@nixpkgs.nixlore.dev>
In-Reply-To: <570037.patch.8d0d255dadb3@nixpkgs.nixlore.dev>
References: <570037@nixpkgs.nixlore.dev> <570037.patch.8d0d255dadb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570037#discussion_r4235380151
X-GitHub-Login: code-asher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-server/package.nix b/pkgs/by-name/co/code-server/package.nix
> @@ -76,37 +77,24 @@ let
> [...]
>    src = fetchFromGitHub {
>      owner = "coder";
>      repo = "code-server";
>      rev = "v${finalAttrs.version}";
>      fetchSubmodules = true;
> -    hash = "sha256-wPTFYCZiUXHTbQiDFlT+VA3c6CITDju8L6tJrV78UZ8=";
> +    postCheckout = ''
> +      git -C "$out" rev-parse HEAD > "$out/.git-revision"

nice!
