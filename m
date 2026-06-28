From: "tempergate" <tempergate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] far2l: Enable plugins
Date: Sun, 28 Jun 2026 23:56:26 +0000
Message-ID: <536419.rc3488744208@nixpkgs.nixlore.dev>
In-Reply-To: <536419.patch.ba75a043c26d@nixpkgs.nixlore.dev>
References: <536419@nixpkgs.nixlore.dev> <536419.patch.ba75a043c26d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536419#discussion_r3488744208
X-GitHub-Login: tempergate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
> @@ -53,57 +87,104 @@ stdenv.mkDerivation rec {
> [...]
> +    # Additional plugins
>      (lib.cmakeBool "USEUCD" withUCD)
>      (lib.cmakeBool "COLORER" withColorer)
>      (lib.cmakeBool "MULTIARC" withMultiArc)
>      (lib.cmakeBool "NETROCKS" withNetRocks)
> +    (lib.cmakeBool "AWS_S3" (withNetRocks && withAWS))
> +    (lib.cmakeBool "IMAGEVIEWER" withImageViewer)
> +    (lib.cmakeBool "ADB" withADB)

MTP turn switch here

`(lib.cmakeBool "MTP" withMTP)`
