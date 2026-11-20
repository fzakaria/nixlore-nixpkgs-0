From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] magnum: init magnum graphics engine and plugins
Date: Fri, 20 Nov 2026 13:11:33 +0000
Message-ID: <583190.rc4642827266@nixpkgs.nixlore.dev>
In-Reply-To: <583190.patch.8f92a5b17173@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev> <583190.patch.8f92a5b17173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190#discussion_r4642827266
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corrade/package.nix b/pkgs/by-name/co/corrade/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  postPatch = ''
> +    # Helper function to skip tests in the root-privileged Nix sandbox
> +    skip_test() {
> +      substituteInPlace "$1" \
> +        --replace-fail "void $2() {" "void $2() { CORRADE_SKIP(\"Skipped in Nix sandbox\");"
> +    }
> +
> +    skip_test src/Corrade/Utility/Test/DirectoryTest.cpp DirectoryTest::mapWriteNoPermission

those issues are mostly about`$HOME != /root`, so here is a fix: https://github.com/arntanguy/nixpkgs/pull/1
