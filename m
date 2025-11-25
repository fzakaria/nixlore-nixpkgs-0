From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dfmt: migrate to pyproject build
Date: Tue, 25 Nov 2025 19:51:52 +0000
Message-ID: <464418.rc2561216108@nixpkgs.nixlore.dev>
In-Reply-To: <464418.rc2554480819@nixpkgs.nixlore.dev>
References: <464418@nixpkgs.nixlore.dev> <464418.rc2554480819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464418#discussion_r2561216108
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/df/dfmt/package.nix b/pkgs/by-name/df/dfmt/package.nix
> @@ -1,31 +1,33 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "poetry.masonry.api" "poetry.core.masonry.api" \
> +      --replace-fail "poetry>=0.12" "poetry-core>=1.0.0"
> +  '';
> +
> +  build-system = [ python3Packages.poetry-core ];
> +

test_dfmt.py::test_get_prefix PASSED                                     [  4%]
test_dfmt.py::TestRegions::test_one_line PASSED                          [  8%]
test_dfmt.py::TestRegions::test_two_lines PASSED                         [ 13%]
test_dfmt.py::TestRegions::test_one_indented_paragraph PASSED            [ 17%]
test_dfmt.py::TestRegions::test_two_indented_paragraphs PASSED           [ 21%]
test_dfmt.py::TestRegions::test_two_paragraphs_in_pound_comment PASSED   [ 26%]
test_dfmt.py::test_empty_selection PASSED                                [ 30%]
test_dfmt.py::test_empty_line PASSED                                     [ 34%]
test_dfmt.py::test_blank_line PASSED                                     [ 39%]
test_dfmt.py::test_keep_small_lines PASSED                               [ 43%]
test_dfmt.py::test_keep_long_words PASSED                                [ 47%]
test_dfmt.py::test_into_two_lines PASSED                                 [ 52%]
test_dfmt.py::test_into_three_lines PASSED                               [ 56%]
test_dfmt.py::test_long_sentence PASSED                                  [ 60%]
test_dfmt.py::test_pound_comment_1_to_2 PASSED                           [ 65%]
test_dfmt.py::test_pound_comment_2_to_3 PASSED                           [ 69%]
test_dfmt.py::test_doxygen PASSED                                        [ 73%]
test_dfmt.py::test_preserve_leading_indent PASSED                        [ 78%]
test_dfmt.py::test_indented_pound_comment PASSED                         [ 82%]
test_dfmt.py::test_pound_paragraphs PASSED                               [ 86%]
test_dfmt.py::test_empty_line_between_regions PASSED                     [ 91%]
test_dfmt.py::test_quoting_simple PASSED                                 [ 95%]
test_dfmt.py::test_quoting_nested PASSED                                 [100%]

============================== 23 passed in 0.03s ==============================
