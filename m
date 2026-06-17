From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CloudReverb: init to v0.5
Date: Wed, 17 Jun 2026 21:39:49 +0000
Message-ID: <532413.c4735784951@nixpkgs.nixlore.dev>
In-Reply-To: <532413@nixpkgs.nixlore.dev>
References: <532413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532413#issuecomment-4735784951
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR.
The standalone and the lv2 work for me, but the vst3 does not:
```
carla-single vst3 results/cloud_reverb-x86_64-linux/lib/vst/CloudReverb.vst3/
['/nix/store/2yhqn4f9hyyjg5gg3kxzlb5qai5xws18-carla-2.5.10/lib/carla/carla-bridge-native', 'vst3', 'results/cloud_reverb-x86_64-linux/lib/vst/CloudReverb.vst3/', '(none)', '0']
libjack.so.0 loaded successfully!
Segmentation fault         (core dumped) carla-single vst3 results/cloud_reverb-x86_64-linux/lib/vst/CloudReverb.vst3/
```

The vst3 should be in ``$out/lib/vst3`` not ``$out/lib/vst``, though I can't imagine that is what causes the crash.
How did you test the vst3?
