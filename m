From: "Gawdl3y" <Gawdl3y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unityhub: add missing dependencies for old editors
Date: Tue, 28 Oct 2025 21:53:17 +0000
Message-ID: <456458.c3458665713@nixpkgs.nixlore.dev>
In-Reply-To: <456458@nixpkgs.nixlore.dev>
References: <456458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456458#issuecomment-3458665713
X-GitHub-Login: Gawdl3y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many VR game projects (including the one I work on) are seemingly stuck on Unity 2019 because Unity removed support for single-pass stereo + deferred rendering in newer versions. See [this thread](https://discussions.unity.com/t/xr-plugin-management-built-in-deferred-single-pass-no-longer-a-option/846196/27) for more info.

Reverting that commit does look like it would be the better option vs. this PR, you're right! I didn't see that in the history when I skimmed it.

Longer term, a way to run Unity 2019 without GConf2 would probably be ideal... I wonder if the library could just be replaced with a stub? The editor doesn't seem to visibly rely on it in any way that I've seen (considering the daemon required definitely isn't hanging around on my system, and nothing seems to be broken). It's only expecting its presence because of dynamic linking.
