From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bash: migrate to by-name
Date: Thu, 04 Dec 2025 00:21:00 +0000
Message-ID: <467654.rc2587003156@nixpkgs.nixlore.dev>
In-Reply-To: <467654.patch.2b7842023348@nixpkgs.nixlore.dev>
References: <467654@nixpkgs.nixlore.dev> <467654.patch.2b7842023348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467654#discussion_r2587003156
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bashFHS/package.nix b/pkgs/by-name/ba/bashFHS/package.nix
> @@ -0,0 +1,7 @@
> +{ bash }:
> +let
> +  bashFHS = bash.override {
> +    forFHSEnv = true;
> +  };
> +in
> +bashFHS

[nitpick] This package creates an unnecessary intermediate variable. The code can be simplified to just `bash.override { forFHSEnv = true; }` without the `let...in` block.
```suggestion
bash.override { forFHSEnv = true; }
```
