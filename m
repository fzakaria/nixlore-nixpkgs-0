From: "tomasz-feliksik" <tomasz-feliksik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlogi: 0.6.25 -> 0.7.1
Date: Wed, 14 Oct 2026 14:09:15 +0000
Message-ID: <554233.c6170319543@nixpkgs.nixlore.dev>
In-Reply-To: <554233@nixpkgs.nixlore.dev>
References: <554233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554233#issuecomment-6170319543
X-GitHub-Login: tomasz-feliksik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @mio-19, thanks for starting this.

I've opened #573733, which updates openlogi to 0.8.13 and addresses the open points here:

- darwin agent (@obvionaoe): the agent is now bundled inside the app.
- darwin build: the tap_callback failure here comes from a test that needs a macOS desktop session, which the build sandbox doesn't have. #573733 skips those tests as I don't know any option to make them pass in CI here.
- arrayref: Cargo.lock pins 0.3.9, released before the compromised 0.3.10.

First commit also fixes the darwin build that is currently broken on master by cargo-bundle 0.12.

I have also one ask to anyone engaged here:
On macOS I've verified what I could without the hardware. The build passes on aarch64-darwin, and on the review runner I checked the app bundle. If anyone here can run it for real on macOS, I'd be glad to work on whatever comes up ;)

If you agree, could we close this one in favour of #573733?

cc @imcvampire
