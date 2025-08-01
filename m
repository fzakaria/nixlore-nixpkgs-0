From: "fdnt7" <fdnt7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hyprland: crash (segfault) at launch on nixos-unstable `17f6bd1`
Date: Fri, 01 Aug 2025 10:35:21 +0000
Message-ID: <429271.c3144099516@nixpkgs.nixlore.dev>
In-Reply-To: <429271@nixpkgs.nixlore.dev>
References: <429271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429271#issuecomment-3144099516
X-GitHub-Login: fdnt7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey all. Thanks to maintainers and everyone else who have acknowledged the issue. `nixos-unstable` revision `94def634a20494ee057c76998843c015909d6311` was recently published, and I've documented my experiences with it in the original issue report above (in EDIT 2).

EDIT: fix wording


> Unsure if this is of use but I thought I would mention it anyways since I'm running into the same issue: I was fiddling around with hyprland multi-GPU support last night and rebooted whilst trying to debug, this was my first reboot after switching to a nixpkgs commit later than `7fd36ee82c0275fb545775cc5e4d30542899511d` and only then did I start to run into the issues described above. Because I happened to be working with files in `/dev/dri/by-path` I noticed that the contents changed after rebooting: (`pci-0000:00:02.0` is the intel iGPU and `pci-0000:01:00.0` is the nvidia dGPU) **Before:**
> 
> ```
> pci-0000:00:02.0-card -> ../card1
> pci-0000:00:02.0-platform-simple-framebuffer.0-card -> ../card0
> pci-0000:00:02.0-render -> ../renderD128
> pci-0000:01:00.0-card -> ../card0
> pci-0000:01:00.0-render -> ../renderD129
> ```
> 
> `card1` and `card0` both in `/dev/dri` **After:**
> 
> ```
> pci-0000:00:02.0-card -> ../card1
> pci-0000:00:02.0-platform-simple-framebuffer.0-card -> ../card0
> pci-0000:00:02.0-render -> ../renderD128
> pci-0000:01:00.0-card -> ../card2
> pci-0000:01:00.0-render -> ../renderD129
> ```
> 
> `card1` and `card2` are present but `card0` is not in `/dev/dri/`.

Interestingly enough, the file contents of `/dev/dri/by-path` for my machine stayed identical between `7fd36ee82c0275fb545775cc5e4d30542899511d` and any other revisions:
```
pci-0000:03:00.0-card -> ../card1
pci-0000:03:00.0-render -> ../renderD128
pci-0000:78:00.0-card -> ../card2
pci-0000:78:00.0-render -> ../renderD129
```
I do reckon that your observation might be tangentially related to the root cause.



> > ended up pointing to the upstream flake, for a bit... until that also crashed on login, as well. Then I reverted back to nixos unstable and got past it
> 
> For me once I updated hyprland flake input, it started crashing on login. I had to switch to stable version in unstable. It's fine now.
> 
> CC [@fufexan](https://github.com/fufexan) [@Vaxry](https://github.com/Vaxry)
> 
> It crashes as of [hyprwm/Hyprland@43966cc](https://github.com/hyprwm/Hyprland/commit/43966cc787c4a8844ac1e7affaadeedde8f4cc60)
> 
> I haven't ran a bisect yet.

I'm not sure if Vaxry has created an alternate GitHub account under the handle `@Vaxry`, but as far as I know his main account is under the handle `@vaxerski`. Feel free to edit your comment if you'd like to CC him.
