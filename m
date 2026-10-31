From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] photoprism: 261007-65faaae5d -> 261029-963b58c50
Date: Sat, 31 Oct 2026 00:25:01 +0000
Message-ID: <581188.rc4429581178@nixpkgs.nixlore.dev>
In-Reply-To: <581188.patch.4e0531c12dad@nixpkgs.nixlore.dev>
References: <581188@nixpkgs.nixlore.dev> <581188.patch.4e0531c12dad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581188#discussion_r4429581178
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photoprism/onnxruntime.nix b/pkgs/by-name/ph/photoprism/onnxruntime.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pname = "photoprism-onnxruntime";
> +  version = "1.31.0";
> +
> +  # photoprism uses yalue/onnxruntime_go which expressly requires finding a version
> +  # of onnxruntime whose API version matches exactly what was found at build time.
> +  # for ease of packaging and maximum compatibility, we'll use on photoprism's own
> +  # pre-built version of onnxruntime here and patch in any additional dependencies.
> +  src = fetchurl {

Not going to block on this, but I would take a look at seeing if we egneric onnx builder could be made with the in-tree onnx and these patches.
