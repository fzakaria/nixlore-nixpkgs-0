From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sunshine: no mouse/keyboard input: Permission denied
Date: Sat, 21 Mar 2026 09:37:29 +0000
Message-ID: <455737.c4102954454@nixpkgs.nixlore.dev>
In-Reply-To: <455737@nixpkgs.nixlore.dev>
References: <455737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455737#issuecomment-4102954454
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was able to reproduce and fix this on NixOS.
> 
> The issue was not video streaming itself, but input injection permissions. Sunshine logs showed:
> 
> Unable to create virtual mouse: Permission denied Unable to create virtual keyboard: Permission denied Root cause was missing uinput access setup on NixOS.
> 
> The working fix was:
> 
> load uinput kernel module set a udev rule for uinput with group input add the Sunshine user to the input group rebuild + reboot (group membership needs a new session)
> 
> I added a troubleshooting section to the NixOS Sunshine wiki with the full config snippet and verification steps: https://nixos.wiki/wiki/Sunshine#Warning:_Unable_to_create_virtual_mouse_.2F_keyboard_.28Permission_denied.29
> 
> Hopefully this helps others hitting the same “video works, input doesn’t” behavior on NixOS.

Did you try this?
https://github.com/NixOS/nixpkgs/issues/455737#issuecomment-3451112321
I feel like your way is a bit more convoluted
