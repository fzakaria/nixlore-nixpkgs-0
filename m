From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1: specify CPE identifier where applicable
Date: Mon, 07 Sep 2026 16:07:06 +0000
Message-ID: <558401.rc3951294034@nixpkgs.nixlore.dev>
In-Reply-To: <558401.rc3903401428@nixpkgs.nixlore.dev>
References: <558401@nixpkgs.nixlore.dev> <558401.rc3903401428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558401#discussion_r3951294034
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/default.nix b/pkgs/development/libraries/gstreamer/default.nix
> @@ -7,6 +7,24 @@
>    ipu6epmtl-camera-hal,
>  }:
>  
> +let
> +  # From around version 1.12.0 on, there is a single CPE identifier for all of GStreamer.
> +  # FIXME: Should gst-plugins-rs follow the main GStreamer versioning or its own deviating version?

Yeah, that would be my approach too. Since I'm not sure about about which product identifier would be used by gst-plugins-rs, I'd like to see which CPEs they use in the wild. However, that is not really possible at the moment, or at least I couldn't find any. My guess is that gst-plugins-rs doesn't have any CVEs of its own (yet) and thus nobody thought about which CPE they'd use. On one hand, it feels unlikely that a GStreamer library hasn't had any CVEs yet, but on the other hand the project is rather young and they did write those plugins in Rust for a reason, so maybe there really is no gst-plugins-rs CVE yet.

Anyways, there's no harm in not assocating gst-plugins-rs with a CPE at the moment, so my suggestion is to just skip it until it becomes clearer which CPE they use.
