From: "zierf" <zierf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obs-studio: Browser source codecs missing
Date: Sun, 09 Nov 2025 07:20:51 +0000
Message-ID: <429162.c3507599591@nixpkgs.nixlore.dev>
In-Reply-To: <429162@nixpkgs.nixlore.dev>
References: <429162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429162#issuecomment-3507599591
X-GitHub-Login: zierf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like h264 videos generally don't work.

---

A test with [HTML5 audio/video tester](https://tools.woolyss.com/html5-audio-video-tester/) shows that AVC and HEVC do not appear to be available for the Nix package.

obs-studio (NixOS)
https://github.com/user-attachments/assets/5d31a1e6-54af-421a-84bf-1b00622b4c84

---

In contrast, the Flatpak version shows that at least AVC could be possible.

com.obsproject.Studio (Flatpak)
https://github.com/user-attachments/assets/88b293df-384e-4b03-be47-e41a535e9d29

---

Chrome (and Firefox) can even utilize HEVC.

google-chrome (NixOS)
I use the additional startup parameters to enable hardware acceleration in Chrome.
```SH
--gtk-version=4 --use-cmd-decoder=passthrough --enable-features=WaylandLinuxDrmSyncobj,AcceleratedVideoDecodeLinuxZeroCopyGL,AcceleratedVideoDecodeLinuxGL,VaapiOnNvidiaGPUs,AcceleratedVideoEncoder
```
https://github.com/user-attachments/assets/1e3ff4e6-cfe0-4ebf-bc58-ca6c0c24953f

https://github.com/user-attachments/assets/e498173f-9949-48ff-a01e-cc40d9980e3c

---

__EDIT:__
The log also contains a line indicating hardware support got disabled.
I couldn't find a way to force enable it anyway.
```
info: [obs-browser]: Version 2.26.2
info: [obs-browser]: CEF Version 138.0.7204.97 (runtime), 138.0.17+gac9b751+chromium-138.0.7204.97 (compiled)
info: [obs-browser]: Blacklisted driver detected, disabling browser source hardware acceleration.
```
---
```SH
$> nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.11 (Xantusia), 25.11.20251105.ae814fd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/mdf5s0a86b7lnh38b71mkgzz5ca9f8gm-source`
```
