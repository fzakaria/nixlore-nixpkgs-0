From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.graphics_cmds: fix issues identified in #565702
Date: Sat, 10 Oct 2026 23:53:27 +0000
Message-ID: <571979.rc4239637749@nixpkgs.nixlore.dev>
In-Reply-To: <571979.rc4239341337@nixpkgs.nixlore.dev>
References: <571979@nixpkgs.nixlore.dev> <571979.rc4239341337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571979#discussion_r4239637749
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/tiffutil.sh b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/tests/tiffutil.sh
> @@ -6,7 +6,7 @@ atf_test_case none_writes_out_tiff_with_no_compression
>  none_writes_out_tiff_with_no_compression_body() {
>      expected_message="1 image written to out.tiff.\n"
>      atf_check -s exit:0 -o inline:"$expected_message" tiffutil -none "$(atf_get_srcdir)/data/input-test-file.tiff"
> -    atf_check -s exit:0 -o file:"$(atf_get_srcdir)/data/expected-compression-none.tiff" cat out.tiff
> +    atf_check -s exit:0 -o ignore tiffcmp "$(atf_get_srcdir)/data/expected-compression-none.tiff" out.tiff

Using `cat` tightly couples the test data to the implementation. If the implementation is changed and doesn’t write data the same way (e.g., `exiftool` strips blocks of unreferenced data from TIFFs that may be preserved by other tools), then the tests will fail until the test data is updated. Having to update test data based on the implementation seems worse to me than using an imperfect tool to perform comparisons.
