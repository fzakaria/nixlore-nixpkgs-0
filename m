From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog(6_1, 6_0): mark for removal using meta.problems
Date: Thu, 19 Mar 2026 11:59:31 +0000
Message-ID: <501237.rc2959582148@nixpkgs.nixlore.dev>
In-Reply-To: <501237.rc2959406899@nixpkgs.nixlore.dev>
References: <501237@nixpkgs.nixlore.dev> <501237.rc2959406899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501237#discussion_r2959582148
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/graylog/graylog.nix b/pkgs/tools/misc/graylog/graylog.nix
> @@ -54,6 +54,10 @@ stdenv.mkDerivation rec {
>      inherit license;
>      inherit maintainers;
>      mainProgram = "graylogctl";
> +    # TODO: remove this after 26.05
> +    problems = lib.optionalAttrs (lib.versions.majorMinor version <= "6.1") {
> +      removal.message = "This package has been marked for removal in 26.11, Please consider upgrading to 7.0 or later to continue using this package after 26.11";

We should really follow the upstream security policy in nixpkgs much as possible see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package for more info. 6.1 and 6.0 have been deprecated for the release versions see https://go2docs.graylog.org/current/setting_up_graylog/supported_versions.htm for more info.
