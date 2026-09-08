From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1: specify CPE identifier where applicable
Date: Tue, 08 Sep 2026 12:12:36 +0000
Message-ID: <558401.c5584936996@nixpkgs.nixlore.dev>
In-Reply-To: <558401@nixpkgs.nixlore.dev>
References: <558401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558401#issuecomment-5584936996
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LordGrimmauld Thanks again for your comments, I've updated the PR with a version that I think should work quite well:
- have `gstreamerCpeParts` sit in `gstreamer.passthru`
- I've added some small logic to detect misuse of `gstreamerCpeParts`, namely passing it a version that doesn't match the version of `gst_all_1.gstreamer`
- and I've reverted back to `lib.meta.cpeFullVersionWithVendor` instead of specifying all of `cpeParts`

Let me know what you think.

Example invocation:
```shell
$ for pkg in gstreamer gst-plugins-base gst-plugins-good gst-plugins-bad gst-plugins-ugly gst-devtools gst-editing-services gst-libav gst-rtsp-server; do nix-instantiate --strict --eval -A "gst_all_1.$pkg.meta.identifiers.cpe"; done
"cpe:2.3:a:gstreamer:gstreamer:1.28.6:*:*:*:*:*:*:*"
"cpe:2.3:a:gstreamer:gstreamer:1.28.6:*:*:*:*:*:*:*"
"cpe:2.3:a:gstreamer:gstreamer:1.28.6:*:*:*:*:*:*:*"
"cpe:2.3:a:gstreamer:gstreamer:1.28.6:*:*:*:*:*:*:*"
"cpe:2.3:a:gstreamer:gstreamer:1.28.6:*:*:*:*:*:*:*"
"cpe:2.3:a:gstreamer:gstreamer:1.28.6:*:*:*:*:*:*:*"
"cpe:2.3:a:gstreamer:gstreamer:1.28.6:*:*:*:*:*:*:*"
"cpe:2.3:a:gstreamer:gstreamer:1.28.6:*:*:*:*:*:*:*"
"cpe:2.3:a:gstreamer:gstreamer:1.28.6:*:*:*:*:*:*:*"
```
