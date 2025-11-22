From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swt: Disable -Werror during build
Date: Sat, 22 Nov 2025 20:02:03 +0000
Message-ID: <461645.rc2553329605@nixpkgs.nixlore.dev>
In-Reply-To: <461645.patch.e76d1539d77d@nixpkgs.nixlore.dev>
References: <461645@nixpkgs.nixlore.dev> <461645.patch.e76d1539d77d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461645#discussion_r2553329605
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swt/package.nix b/pkgs/by-name/sw/swt/package.nix
> @@ -77,6 +77,9 @@ stdenv.mkDerivation (finalAttrs: {
>    # GTK4 is not supported yet. See:
>    # https://github.com/eclipse-platform/eclipse.platform.swt/issues/652
>    makeFlags = "gtk3";
> +
> +  postPatch = "sed -i '/^CFLAGS += -Werror$/d' library/make_linux.mak";

Now I realize that this PR is disabling warnings turning into errors, and it doesn't turn all errors into warnings with `-Wno-error` in `NIX_CFLAGS_COMPILE`. It would be better to use here `substituteInPlace --replace-fail` in any case.
