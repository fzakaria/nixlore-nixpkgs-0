From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.1.20
Date: Tue, 27 Jan 2026 08:41:55 +0000
Message-ID: <482651.rc2730883994@nixpkgs.nixlore.dev>
In-Reply-To: <482651.rc2730558948@nixpkgs.nixlore.dev>
References: <482651@nixpkgs.nixlore.dev> <482651.rc2730558948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482651#discussion_r2730883994
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code-bin/package.nix b/pkgs/by-name/cl/claude-code-bin/package.nix
> @@ -0,0 +1,106 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchurl,
> +  installShellFiles,
> +  makeWrapper,

@drupol recommended this with the following reason: The first one creates a script using bash, while the second use a compiled C code. The manual recommends using makeBinaryWrapper. makeBinaryWrapper offers also a better compatibility with Darwin platforms.
