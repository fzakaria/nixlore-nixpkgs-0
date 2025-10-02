From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-ebpf-exporter: 2.4.2 -> 2.5.1
Date: Thu, 02 Oct 2025 14:41:44 +0000
Message-ID: <447992.rc2399072267@nixpkgs.nixlore.dev>
In-Reply-To: <447992.patch.f6ef59f470ca@nixpkgs.nixlore.dev>
References: <447992@nixpkgs.nixlore.dev> <447992.patch.f6ef59f470ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447992#discussion_r2399072267
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-ebpf-exporter/package.nix b/pkgs/by-name/pr/prometheus-ebpf-exporter/package.nix
> @@ -1,82 +1,78 @@
> [...]
> -in
> -buildGoModule.override
> -  {
> -    stdenv = pkgs.clangStdenv;
> -  }
> -  {
> -    name = "ebpf_exporter";
> +buildGoModule.override { stdenv = clangStdenv; } (finalAttrs: {

Why do we have to use clangStdenv? Please add an inline comment: https://github.com/NixOS/nixpkgs/pull/416728
