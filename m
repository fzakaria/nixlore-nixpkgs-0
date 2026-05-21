From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunshine: 2025.924.154138 -> 2026.516.143833
Date: Thu, 21 May 2026 22:26:57 +0000
Message-ID: <522799.rc3284721921@nixpkgs.nixlore.dev>
In-Reply-To: <522799.patch.616a8cde25df@nixpkgs.nixlore.dev>
References: <522799@nixpkgs.nixlore.dev> <522799.patch.616a8cde25df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522799#discussion_r3284721921
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
> @@ -60,81 +63,105 @@
> [...]
> +  # Prebuilt FFmpeg binaries from build-deps release matching the submodule commit
> +  ffmpegDepsTag = "v2026.516.30821";
> +  ffmpegBinaries = stdenv.mkDerivation {
> +    pname = "sunshine-ffmpeg-binaries";
> +    version = ffmpegDepsTag;
> +
> +    src = fetchurl {
> +      url = "https://github.com/LizardByte/build-deps/releases/download/${ffmpegDepsTag}/Linux-x86_64-ffmpeg.tar.gz";

sunshine builds on `aarch64` and `x86_64` linux and darwin, so may need more complex logic here to use the correct binaries? alternative is to build from source, which would be preferred/more flexible?
