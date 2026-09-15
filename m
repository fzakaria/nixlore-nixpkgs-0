From: "arcayr" <arcayr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipass: init at 2026.09.0
Date: Tue, 15 Sep 2026 05:25:21 +0000
Message-ID: <562875.c5675205855@nixpkgs.nixlore.dev>
In-Reply-To: <562875@nixpkgs.nixlore.dev>
References: <562875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562875#issuecomment-5675205855
X-GitHub-Login: arcayr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

edit: the below assumes you have the flakes and `nix-command` cli, but if you can use the flake in the chipass repo you should be set on this front. not 100% sure where you are on the nix scale so apologies if any of this is obvious, just wanted to get it clear from the get-go.

---

> How do I replicate the failure?

sorry, i was going to message you on fedi but didn't want to bother you with something that is probably some niche nix packaging bug. 😅
```
nix run github:provokateurin/nixpkgs/chipass-init#chipass
```
will pull this pr, build it, and run it.

if you're wanting env vars in you'll also need `--impure`:
```
QT_DEBUG_PLUGINS=1 QT_STYLE_OVERRIDE=Breeze nix run --impure github:provokateurin/nixpkgs/chipass-init#chipass
```
i'm not on kde but if i inject breeze into my env w/ `nix shell nixpkgs#kdePackages.breeze`, and then run the second command, it shows up using breeze.

https://github.com/user-attachments/assets/caa032ed-847d-4d2e-b8a7-98b78b057547

if you want the underlying dev env to go full manual you can `nix develop github:provokateurin/nixpkgs/chipass-init#chipass`. each of the steps the nix deriv takes can be done manually then:
```
unpackPhase && patchPhase && configurePhase;

# ... do whatever 

buildPhase;
```
normally it'd be something like abi compat issues with the version of qt, but that doesn't seem to be the issue here because it works with the `QT_STYLE_OVERRIDE` command, and i peeped the chipass source which doesn't seem to be doing anything odd with qt.
