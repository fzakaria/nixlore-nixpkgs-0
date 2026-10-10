From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.graphics_cmds: fix issues identified in #565702
Date: Sat, 10 Oct 2026 21:38:23 +0000
Message-ID: <571979.rc4239293965@nixpkgs.nixlore.dev>
In-Reply-To: <571979.patch.0b6e7bcc3db6@nixpkgs.nixlore.dev>
References: <571979@nixpkgs.nixlore.dev> <571979.patch.0b6e7bcc3db6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571979#discussion_r4239293965
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/tiffutil.sh b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/tiffutil.sh
> @@ -77,16 +85,16 @@ cat_with_multiple_files_issues_warning_if_all_not_same_dimensions_body() {
> [...]
>          "$(atf_get_srcdir)/data/input-test-file-4x4.tiff"
> -    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-multi-image-different-size-cat-file.tiff" cat out.tiff
> +    atf_check -s exit:0 -o ignore tiffcmp "$(atf_get_srcdir)/data/expected-multi-image-different-size-cat-file.tiff" out.tiff
>  }
>  
>  atf_test_case cat_with_multiple_files_does_not_issue_warning_if_point_sizes_are_the_same
> -cat_with_multiple_files_issues_warning_if_all_not_same_dimensions_body() {
> +cat_with_multiple_files_does_not_issue_warning_if_point_sizes_are_the_same() {

you should append `_body` to the name and list it in the init function
