From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/treefmt: add markdown-code-runner
Date: Tue, 05 Aug 2025 15:18:58 +0000
Message-ID: <427460.rc2254672692@nixpkgs.nixlore.dev>
In-Reply-To: <427460.patch.a7b3b2584a7b@nixpkgs.nixlore.dev>
References: <427460@nixpkgs.nixlore.dev> <427460.patch.a7b3b2584a7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427460#discussion_r2254672692
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -75,6 +75,22 @@ let
> [...]
> +        settings.formatter.markdown-code-runner = {
> +          command = pkgs.lib.getExe pkgs.markdown-code-runner;
> +          options = [
> +            "--config=${
> +              pkgs.writers.writeTOML "markdown-code-runner-config" {
> +                presets.nixfmt = {
> +                  language = "nix";
> +                  command = [ (pkgs.lib.getExe pkgs.nixfmt-rfc-style) ];

I think this is now `nixfmt`, per https://github.com/NixOS/nixpkgs/pull/425068
