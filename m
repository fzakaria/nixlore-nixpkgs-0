From: "ipetkov" <ipetkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] photoprism: 261007-65faaae5d -> 261029-963b58c50
Date: Sat, 31 Oct 2026 01:33:56 +0000
Message-ID: <581188.rc4429819157@nixpkgs.nixlore.dev>
In-Reply-To: <581188.rc4429581178@nixpkgs.nixlore.dev>
References: <581188@nixpkgs.nixlore.dev> <581188.rc4429581178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581188#discussion_r4429819157
X-GitHub-Login: ipetkov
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

Not at all opposed if someone can figure out how to make it work, but everything I tried would always lead to segfaults and I'm a bit out of my depth to debug whether its something wrong with the CGO bindings, the onnxruntime build, or the model itself. I don't discount doing something wrong myself (so if someone comes across this and wants to fix things please do!) but here's a list of things I tried:

* using the current packaged verison of `onnxruntime`, didn't work since photoprism's usage of `yalue/onnxruntime_go` means the API version of the library needs to exactly match the version of `yalue/onnxruntime_go` was built for, so it does not get loaded
* I tried patching `yalue/onnxruntime_go` to force it to use the currently packaged version of `onnxruntime` (as per their own instructions) but that led to immediate segfaults when loading either the `sface` or `yunet` models
* I tried changing (overriding) the `onnxruntime` package to update to the version that `yalue/onnxruntime_go` wanted (which was 1.29.1 at the time i tried it) but that also led to segfaults
* I also noticed that `onnxruntime` in nixpkgs is quite a few versions behind the latest release, and its a few versions behind what `yalue/onnxruntime_go` points to (1.31.0 as of the latest photoprism release) and (re)packaging it with a newer version looks complicated enough that I did not try further and left it up to the maintainers to work it out when they are ready
