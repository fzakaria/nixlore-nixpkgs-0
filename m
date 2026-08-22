From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] v4l related changes
Date: Sat, 22 Aug 2026 13:08:26 +0000
Message-ID: <452012.c5380577373@nixpkgs.nixlore.dev>
In-Reply-To: <452012@nixpkgs.nixlore.dev>
References: <452012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452012#issuecomment-5380577373
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Overall LGTM, is this all of v4l-utils revdeps changed, or did some have to stay?

not sure what revdeps means, if you're asking if I did this to all `v4l-utils` occurrences I could find then that's not true

my process was grepping for `v4l-utils`, going through each one, cloning the project and grepping for v4l in its sources

if the results gave me nothing I grepped for the binary names from `${v4l-utils}/bin/*`

I have 2 examples of packages that do depend on the binaries in `v4l-utils`:

- [edid-generator](https://github.com/akatrevorjay/edid-generator/blob/476a016d8b488df749bf6d6efbf7b9fbfb2e3cb8/Makefile#L22) using `edid-decode` in its makefile at build time and having it in [`nativeBuildInputs`](https://github.com/NixOS/nixpkgs/blob/b01571f3d0838765a34ef861b77bb99340a09743/pkgs/by-name/ed/edid-generator/package.nix#L38)

- [camera-streamer](https://github.com/ayufan/camera-streamer/blob/e17a86e4f9bd0fda4bd901f14a5e2eef682962f8/device/camera/camera_input.c#L22) calling `v4l2-ctl` at runtime and [wrapping the binary's `PATH` to have it at runtime](https://github.com/NixOS/nixpkgs/blob/b01571f3d0838765a34ef861b77bb99340a09743/pkgs/by-name/ca/camera-streamer/package.nix#L66)
