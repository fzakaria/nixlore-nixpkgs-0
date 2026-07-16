From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Thu, 16 Jul 2026 11:05:25 +0000
Message-ID: <535285.c4991100982@nixpkgs.nixlore.dev>
In-Reply-To: <535285@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#issuecomment-4991100982
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just pushed the update to version 1.6.1.
From my POV, the current state of the PR is looking quite good.
* The `paho-mqtt` version issue is resolved now because @dotlambda added `paho-mqtt_1` a few days ago (thanks!)
* The device builder works fine (tested on a few of my personal configurations)
* I think I've catched all cases of required absolute path patching in `esphome`
* All review comments so far have been addressed

There are a few more work items, but I'd really prefer if we could address them independently in follow-up PRs because it'd be nice to have a baseline working device builder in master, and I would prefer this PR to not blow up in complexity:
* ESPHome 2026.7.0 was just released (https://esphome.io/changelog/2026.7.0). I'd prefer to keep this PR at 2026.6.5 though because I'd like to test that version a bit more (my gut feeling says there might be some breakage)
* I don't yet have a nice solution for the device state monitor API issue (https://github.com/NixOS/nixpkgs/pull/535285#issuecomment-4970807219), but the device builder works fine without it, it's just a QoL feature to display the ESPHome version and MAC address as far as I understand
* I haven't had the chance to really test the remote build feature (see https://github.com/NixOS/nixpkgs/pull/535285#issuecomment-4971076950), and it would probably require some more patching here and there
* We need to adapt the NixOS module to use the new device builder over the old dashboard (but it should still work fine with 2026.6.5)

@karlbeecken @dotlambda @mweinelt @SuperSandro2000 
I'd appreciate it if you could take another look at the packge, if you find the time. Thanks for all the review comments so far.
