From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] extera-next: init at unstable-2026-07-17
Date: Mon, 20 Jul 2026 07:43:11 +0000
Message-ID: <543540.rc3612686650@nixpkgs.nixlore.dev>
In-Reply-To: <543540.patch.8b75215ec9c3@nixpkgs.nixlore.dev>
References: <543540@nixpkgs.nixlore.dev> <543540.patch.8b75215ec9c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543540#discussion_r3612686650
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extera-next/package.nix b/pkgs/by-name/ex/extera-next/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +in
> +flutter341.buildFlutterApplication (
> +  rec {
> +    pname = "extera-next";
> +    version = "unstable-2026-07-17";
> +    # this parameters brake build:
> +    # strictDeps = true;
> +    # __structuredAttrs = true;

This might be because you don't have your `nativeBuildInputs`(build-time) and `buildInputs` (runtime) in the right places. strictDeps enforces the separation of the two, well, strictly.
