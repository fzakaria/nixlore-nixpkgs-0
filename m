From: "jackboykin" <jackboykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_9: init at 9.0
Date: Tue, 04 Aug 2026 23:46:02 +0000
Message-ID: <549282.c5185851454@nixpkgs.nixlore.dev>
In-Reply-To: <549282@nixpkgs.nixlore.dev>
References: <549282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549282#issuecomment-5185851454
X-GitHub-Login: jackboykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building here, all Vulkan filters are missing. 9.0 compiles them at build time with glslc, and this PR doesn't supply one, so configure silently drops them:

```text
# this PR (#549282)
❯ ^/nix/store/xrin6xsffasd8z7qhqm66dc1pnfapla3-ffmpeg-9.0-bin/bin/ffmpeg -hide_banner -filters | lines | where $it =~ vulkan | length
0

# #549291
❯ ^/nix/store/wxznm6dwz2w1awbzmsi7yj4q8h9csmzy-ffmpeg-9.0-bin/bin/ffmpeg -hide_banner -filters | lines | where $it =~ vulkan | length
18
```

My PR at #549291 addresses this and a few other 9.0 changes. I checked for duplicates ~30 minutes before publishing and didn't recheck, sorry for the overlap. I don't mind which of the two lands let me know what you'd prefer.
