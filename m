From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: Fix HID on 6.18
Date: Sun, 19 Oct 2025 14:12:44 +0000
Message-ID: <453533.c3419699835@nixpkgs.nixlore.dev>
In-Reply-To: <453533@nixpkgs.nixlore.dev>
References: <453533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453533#issuecomment-3419699835
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~@K900 I'm not sure that will actually fix it, will it? We'll still fail because we'll still be trying to do `HID=m` and `HID_HAPTIC=y`, which isn't valid. And if we just remove `HID_HAPTIC=y`, then instead I think we'll get `HID_HAPTIC=n`, which isn't exactly right either.~~

Nope, I was wrong. `HID=m` + `HID_HAPTIC=y` *does* actually seem to work. Which seems odd, given that this configuration is why the `HID_HAPTIC = whenAtLeast "6.18" yes;` fix didn't work in rc1....
