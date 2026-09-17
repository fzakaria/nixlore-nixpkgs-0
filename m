From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-2: add x-initrd.mount to nixStoreMountOpts
Date: Thu, 17 Sep 2026 13:31:02 +0000
Message-ID: <560805.c5715182248@nixpkgs.nixlore.dev>
In-Reply-To: <560805@nixpkgs.nixlore.dev>
References: <560805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560805#issuecomment-5715182248
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

uh, because it will literally completely break shutdown scripts? The [umount loop](https://github.com/systemd/systemd/blob/d8b9dacaf93397405e2431633d88baf625a458d5/src/shutdown/shutdown.c#L524) happens before [shutdown scripts are run](https://github.com/systemd/systemd/blob/d8b9dacaf93397405e2431633d88baf625a458d5/src/shutdown/shutdown.c#L629-L637). Removing this patch is going to break a supported systemd feature.

I agree with the aversion to patches in general, but I'm sorry, this is too far. "I only care that the error message in our tests goes away, not if it's correct" is a completely ridiculous extent to take this to, @nikstur.
