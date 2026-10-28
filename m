From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchelf: Launching any JACK clients cause segmentation faults. (originally filed as pipewire)
Date: Wed, 28 Oct 2026 12:21:10 +0000
Message-ID: <579810.c6468831866@nixpkgs.nixlore.dev>
In-Reply-To: <579810@nixpkgs.nixlore.dev>
References: <579810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579810#issuecomment-6468831866
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW since I was pinged I agree with K900 that it does look patchelf related, given what I have seen thus far. Both crashes land at the same offset in ld-linux, and Reaper’s kernel line shows error 7 (a write to a read-only page) inside the dynamic linker, which fits a corrupted binary. Pinning back to before the patchelf update fixing it also makes it stronger.
