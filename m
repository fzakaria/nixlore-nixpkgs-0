From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: init at 0-unstable-2025-01-06
Date: Sun, 24 Aug 2025 00:02:18 +0000
Message-ID: <428206.rc2296382125@nixpkgs.nixlore.dev>
In-Reply-To: <428206.rc2296374534@nixpkgs.nixlore.dev>
References: <428206@nixpkgs.nixlore.dev> <428206.rc2296374534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428206#discussion_r2296382125
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphite-editor/package.nix b/pkgs/by-name/gr/graphite-editor/package.nix
> @@ -0,0 +1,155 @@
> [...]
> +
> +let
> +  cef = libcef.overrideAttrs (
> +    finalAttrs: previousAttrs: {
> +      # Version needs to match the version used by cef crate
> +      version = "139.0.17";
> +      gitRevision = "6c347eb";
> +      chromiumVersion = "139.0.7258.31";

`libcel` uses a pre-build binary instead of building from source, moves independently of `chromium` and has no oversight from us.

This is nonetheless a bad idea. There is absolutely no way someone will keep track of all the vulnerabilities this `libcef.overrideAttrs` ships. And as per #421201 this should not use `.overrideAttrs` anyway.
