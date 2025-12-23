From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chartdb: init at 1.19.0
Date: Tue, 23 Dec 2025 01:41:58 +0000
Message-ID: <473469.rc2641682756@nixpkgs.nixlore.dev>
In-Reply-To: <473469.patch.d5b46bfdb487@nixpkgs.nixlore.dev>
References: <473469@nixpkgs.nixlore.dev> <473469.patch.d5b46bfdb487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473469#discussion_r2641682756
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chartdb/package.nix b/pkgs/by-name/ch/chartdb/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  nodejs_24,
> +}:
> +let
> +  name = "chartdb";
> +  version = "1.19.0"; # https://github.com/chartdb/chartdb/releases
> +in
> +buildNpmPackage {
> +  pname = name;

The `let` binding introduces unnecessary indirection by defining `name` and `version` variables that are only used once. Following nixpkgs conventions, packages should use `buildNpmPackage rec` to allow direct use of `pname` and `version` throughout the derivation. This pattern is widely used across similar packages in pkgs/by-name for better readability and maintainability.
