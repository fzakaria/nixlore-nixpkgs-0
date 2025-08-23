From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: init at 0-unstable-2025-01-06
Date: Sat, 23 Aug 2025 23:29:54 +0000
Message-ID: <428206.rc2296374534@nixpkgs.nixlore.dev>
In-Reply-To: <428206@nixpkgs.nixlore.dev>
References: <428206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428206#discussion_r2296374534
X-GitHub-Login: Ma27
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

I assume this means that chromium security-releases won't bubble down to this package immediately, right? Though I don't know what / how many parts of chromium are actually used by cef.

Might still make sense to get an opinion from the chromium maintainers, cc @emilylange @networkException
