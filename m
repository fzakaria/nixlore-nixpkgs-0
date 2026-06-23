From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gst_all_1.gst-*: 1.26.11 -> 1.28.4
Date: Tue, 23 Jun 2026 19:26:09 +0000
Message-ID: <514056.rc3462375886@nixpkgs.nixlore.dev>
In-Reply-To: <514056.rc3446301041@nixpkgs.nixlore.dev>
References: <514056@nixpkgs.nixlore.dev> <514056.rc3446301041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514056#discussion_r3462375886
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
> @@ -326,6 +333,10 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.mesonEnable "webrtcdsp" webrtcAudioProcessingSupport)
>      (lib.mesonEnable "isac" webrtcAudioProcessingSupport)
>    ]
> +  ++ lib.mapAttrsToList lib.mesonEnable {

I'd like to do this as well, but I wanted to keep the staging PR small-ish. Since the option conversion shouldn't change the derivation, it should be possible to do it without causing any rebuilds in a separate PR.
