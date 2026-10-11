From: "9Prestidigitator" <9Prestidigitator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tone3000: init at 0.0.12
Date: Sun, 11 Oct 2026 17:01:43 +0000
Message-ID: <571548.c6111462959@nixpkgs.nixlore.dev>
In-Reply-To: <571548@nixpkgs.nixlore.dev>
References: <571548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571548#issuecomment-6111462959
X-GitHub-Login: 9Prestidigitator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tone3000 currently relies on a number of libraries that aren't in `nixpkgs` yet. For example, it's using a much newer, patched version of `JUCE`. 

A source build can fetch those dependencies directly, like in your derivation. But maintaining that integration across releases is additional work, so I proposed the upstream binaries as an alternative alongside your source-build effort. `envoy-bin` was introduced because maintaining the source build made updates difficult (https://github.com/NixOS/nixpkgs/pull/395023).

I just see this as a way to get tone3000 working for everyone quickly while we wait for a complete source-based derivation. If your source-based derivation gets merged before then I'm happy to close this.

edit: Did not see the part about the api key, I will look into that.
