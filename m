From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.wgsl-analyzer.wgsl-analyzer: init at 0.10.178
Date: Sun, 20 Jul 2025 06:22:33 +0000
Message-ID: <425915.rc2217616198@nixpkgs.nixlore.dev>
In-Reply-To: <425915.rc2217587968@nixpkgs.nixlore.dev>
References: <425915@nixpkgs.nixlore.dev> <425915.rc2217587968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425915#discussion_r2217616198
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/wgsl-analyzer.wgsl-analyzer/default.nix b/pkgs/applications/editors/vscode/extensions/wgsl-analyzer.wgsl-analyzer/default.nix
> @@ -0,0 +1,39 @@
> +{
> +  lib,
> +  vscode-utils,
> +  jq,
> +  moreutils,
> +  wgsl-analyzer,
> +  setDefaultServerPath ? true,

What I mean is that even without using this option, the value you set for it is a **default value**. Meaning, it can be overridden by the end user already, there's no need to have a toplevel flag, not any single other extension is doing that. This is also why the value of the property ends with `.default`. (`.properties."wgsl-analyzer.server.path".default`).
