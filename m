From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] onnxruntime: add OpenVINO EP support
Date: Thu, 04 Jun 2026 06:42:53 +0000
Message-ID: <527714.rc3354024779@nixpkgs.nixlore.dev>
In-Reply-To: <527714.rc3353554105@nixpkgs.nixlore.dev>
References: <527714@nixpkgs.nixlore.dev> <527714.rc3353554105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527714#discussion_r3354024779
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
> @@ -390,6 +412,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>      inherit protobuf;
>      tests = lib.optionalAttrs pythonSupport {
>        python = python3Packages.onnxruntime;
> +      withTests = onnxruntime.override { openvinoSupport = false; };

`openVinosupport` turns off `doCheck` as it'd fail, so disabling openvino means the tests actually run.
currently verifying if that's still the case, like it was 6 months ago, thanks for pointing it out.
