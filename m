From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.comet-ml: 3.55.0 -> 3.58.1
Date: Tue, 16 Jun 2026 10:01:37 +0000
Message-ID: <532236.rc3419791331@nixpkgs.nixlore.dev>
In-Reply-To: <532236.rc3419551749@nixpkgs.nixlore.dev>
References: <532236@nixpkgs.nixlore.dev> <532236.rc3419551749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532236#discussion_r3419791331
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/executorch/default.nix b/pkgs/development/python-modules/executorch/default.nix
> @@ -68,19 +68,19 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
> [...]
> -          'flatc_path = "${lib.getExe pkgs.flatbuffers}"'
> -    ''
> +    # ''
> +    #   substituteInPlace exir/_serialize/_flatbuffer.py \
> +    #     --replace-fail \
> +    #       'flatc_path = "flatc"' \
> +    #       'flatc_path = "${lib.getExe pkgs.flatbuffers}"'
> +    # ''

Hmm. The patch did not apply to the latest version, and when I looked at the source,  Newer versions of executorch seems to have more logic which allows for passing `$FLATC_EXECUTABLE` through the environment: https://github.com/pytorch/executorch/blob/e257a7169007a81be608a1156e8a5f62ec3d0133/exir/_serialize/_flatbuffer.py#L300

But you're right that this needs to be patched so that we don't need to pass `$FLATC_EXECUTABLE` at runtime. Will fix in a sec...
