From: "robertjakub" <robertjakub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog(6_1, 6_0): mark for removal using meta.problems
Date: Thu, 19 Mar 2026 11:22:30 +0000
Message-ID: <501237.rc2959406899@nixpkgs.nixlore.dev>
In-Reply-To: <501237.patch.7cc9079a3b38@nixpkgs.nixlore.dev>
References: <501237@nixpkgs.nixlore.dev> <501237.patch.7cc9079a3b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501237#discussion_r2959406899
X-GitHub-Login: robertjakub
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

26.11 not 26.05? We will keep the unsupported version for six more months...
