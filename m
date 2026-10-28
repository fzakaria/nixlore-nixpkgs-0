From: "silikeite" <silikeite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchelf: Launching any JACK clients cause segmentation faults. (originally filed as pipewire)
Date: Wed, 28 Oct 2026 23:59:45 +0000
Message-ID: <579810.c6483937004@nixpkgs.nixlore.dev>
In-Reply-To: <579810@nixpkgs.nixlore.dev>
References: <579810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579810#issuecomment-6483937004
X-GitHub-Login: silikeite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I just tested the same logic as this commit that just referenced this exact issue and it works perfectly.
https://github.com/camdenboren/nixos/commit/40b16c04cfd15f3bbdd8fe9c5bd739a98d2123a6

Uses patchelf 15.2 from stable and changes nothing else about the applications.

I think this probably confirms that the real issue is with patchelf. The fix can probably be backported to the affected packages (I am so far aware of Reaper, Bitwig, Pianoteq, and Renoise. 

Can someone check if https://github.com/NixOS/patchelf/pull/672 or https://github.com/NixOS/nixpkgs/pull/578975 fixes these??? I don't know how to test these myself.
