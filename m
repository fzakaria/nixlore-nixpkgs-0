From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gst_all_1.gst-plugins-bad: refactor mesonFlags and add support for additional plugins
Date: Wed, 19 Aug 2026 11:59:53 +0000
Message-ID: <551844.rc3812734562@nixpkgs.nixlore.dev>
In-Reply-To: <551844.rc3807024759@nixpkgs.nixlore.dev>
References: <551844@nixpkgs.nixlore.dev> <551844.rc3807024759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551844#discussion_r3812734562
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
> @@ -441,6 +488,33 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        "photography"
> +        "play"
> +        "player"
> +        "plugins-bad"
> +        "sctp"
> +        "transcoder"
> +        "webrtc"
> +        "webrtc-nice"

Yeah, I'm quite sure we unconditionally build `webrtc` and `webrtc-nice` in all cases.
Anyways, I've added an explicit `webrtc = true` to `mesonFlags` above for clarity
