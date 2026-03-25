From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser{,-bin}: rename old pkg, build from source
Date: Wed, 25 Mar 2026 22:18:58 +0000
Message-ID: <503470.c4130202111@nixpkgs.nixlore.dev>
In-Reply-To: <503470@nixpkgs.nixlore.dev>
References: <503470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503470#issuecomment-4130202111
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A consistent browser fingerprint is pretty critical for mullvad-browser. The source build should have an identical fingerprint thanks to the r13y efforts from the tor project and mullvad.

I agree. I just tested both builds using https://abrahamjuliot.github.io/creepjs/, and they have almost everywhere the same values, including the "fingerprint (FP) ID", but not the fuzzy one. The most differences are in webgl and canvas, but there randomness is inserted, so that's expected. The other value I noticed is at the very bottom, the (memory?) stack size consistently differs.

binary build in nixpkgs (value 29532):
https://github.com/user-attachments/assets/4c1a8c5e-0a4b-424f-81d0-fec0c2fda7f8

source build in this PR (value 29516):
https://github.com/user-attachments/assets/0e9cdc28-c093-4a1b-89f1-19d37bacafc0

I invite everyone to test. Besides this one value, which might really be a fingerprint killer and upstream bug, the first results look quite good.

---
I address your nix comments in the coming days.
