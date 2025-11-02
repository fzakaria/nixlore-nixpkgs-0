From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] onnxruntime: add support for openvino execution provider
Date: Sun, 02 Nov 2025 09:42:27 +0000
Message-ID: <457745.rc2484622087@nixpkgs.nixlore.dev>
In-Reply-To: <457745.patch.890d334a7d09@nixpkgs.nixlore.dev>
References: <457745@nixpkgs.nixlore.dev> <457745.patch.890d334a7d09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457745#discussion_r2484622087
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich-machine-learning/package.nix b/pkgs/by-name/im/immich-machine-learning/package.nix
> @@ -52,6 +52,14 @@ python.pkgs.buildPythonApplication rec {
> [...]
>  
> +  disabledTests = [
> +    # These tests fail with OpenVINO-enabled onnxruntime
> +    # (https://github.com/immich-app/immich/issues/23456)
> +    "test_recognition"
> +    "test_recognition_adds_batch_axis_for_ort"
> +    "test_recognition_does_not_add_batch_axis_if_exists"
> +  ];

I tried to make this use a onnxruntime with openvino disabled so we test what upstream tests, but no matter what I did these tests would use the openvino-enabled onnxruntime. If anybody has ideas, it would be great.
