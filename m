From: "JonathanTroyer" <JonathanTroyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: morgen: GPU access not allowed
Date: Thu, 18 Jun 2026 20:24:07 +0000
Message-ID: <507495.c4745840582@nixpkgs.nixlore.dev>
In-Reply-To: <507495@nixpkgs.nixlore.dev>
References: <507495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507495#issuecomment-4745840582
X-GitHub-Login: JonathanTroyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4.0.4 is broken on Linux generally; it calls `disableHardwareAcceleration` and then the Sentry integration calls `getGPUInfo`, which fails due to hardware acceleration being disabled. This is fixed in version 4.0.5, and there's an [open PR to update to 4.0.6](https://github.com/NixOS/nixpkgs/pull/516251). This package should be marked broken until that PR is merged @justanotherariel .
