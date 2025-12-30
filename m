From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALVR: Errors with 'Failed to create VAAPI encoder'
Date: Tue, 30 Dec 2025 13:49:30 +0000
Message-ID: <469740.c3699407265@nixpkgs.nixlore.dev>
In-Reply-To: <469740@nixpkgs.nixlore.dev>
References: <469740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469740#issuecomment-3699407265
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might still be NixOS only: [alvr-org/ALVR#3110 (comment)](https://github.com/alvr-org/ALVR/issues/3110#issuecomment-3691553470)

That person has a separate issue since they’re on NVidia (tho I cannot reproduce it either, it may be related to a preexisting issue with hardware encoding on this package with nvidia gpus)

> Same issue here and I found another group of people, seems to be effecting all nixos amd users, hoping it gains some traction. [alvr-org/ALVR#3134 (comment)](https://github.com/alvr-org/ALVR/issues/3134#issuecomment-3698673342)

Tho yeah, it does seem to be exclusive to NixOS, let’s keep this issue open for now then.

As someone mentioned on that issue, this might have been once again broken by a separate change in nixpkgs (*sigh*, God forbid nixpkgs maintainers test stuff before backporting breakages…). Since I don’t own an AMD GPU (and am away from my VR headset for the holidays) and cannot reproduce this, it would be really useful if one of you could:

1. Check if this is still an issue on latest NixOS unstable
2. If so, bisect nixpkgs and find the commit that broke this (don’t ask me, I also just gave up on this last time I tried, but people in the NixOS Gaming Matrix group might be able to help with that and now jujutsu bisect seems to be a thing so it might be less of a pain in the ass)
3. While we don’t find a fix for this, a workaround might be enabling Software Encoding in ALVR settings. Try that if you just want to play some VR.

Finding the culprit commit would really help figuring out what I need to do to fix
