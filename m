From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 2025.1.5526-1 -> 2026.0.5677-1
Date: Mon, 31 Aug 2026 18:37:25 +0000
Message-ID: <558407.c5482797158@nixpkgs.nixlore.dev>
In-Reply-To: <558407@nixpkgs.nixlore.dev>
References: <558407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558407#issuecomment-5482797158
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran an analysis with GPT-5.6 Sol. These are the dependencies it shows as potential culprits.
This fails after entering credentials so I don't think we can automate the test? How did you bisect?
I'm currently testing the previous version of gstreamer+plugins which means lots of rebuilding.
If someone tests another dependency drop a comment so we don't overlap.

| Dependency | Working | New | Assessment |
| :--- | :--- | :--- | :--- |
| GStreamer | 1.28.5 | 1.28.6 | High likelihood |
| gst-plugins-base | 1.28.5 | 1.28.6 | High likelihood |
| gst-plugins-bad | 1.28.5 | 1.28.6 | Medium-high; may be dynamically loaded |
| glibc | 2.42-67 | 2.42-84 | Medium-high |
| nghttp2 | 1.69.0 | 1.70.0 | Medium |
| libffi | 3.7.1 | 3.8.0 | Low-medium; used through GLib/GObject |
| systemd/libudev | 261.1 | 261.2 | Low; likely peripherals/device discovery |
| FFmpeg headless | 9.0 | 9.0.1 | Low-medium; streaming decode path |
| libcamera | 0.7.0 | 0.7.2 | Low |
| publicsuffix-list | 2026-07-25 | 2026-08-14 | Low |
| unbound | 1.25.2 | 1.26.0 | Low-medium; DNS/TLS transitive path |
| expat | 2.8.2 | 2.8.3 | Low |
| libffi | 3.7.1 | 3.8.0 | Low-medium |
| systemd | 261.1 | 261.2 | Low |
| SDL3 | 3.4.12 | 3.4.14 | Very low |
