From: "mathkimchi" <mathkimchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Touchpad acting as mouse after suspend
Date: Sat, 22 Aug 2026 05:14:32 +0000
Message-ID: <551770.c5378141229@nixpkgs.nixlore.dev>
In-Reply-To: <551770@nixpkgs.nixlore.dev>
References: <551770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551770#issuecomment-5378141229
X-GitHub-Login: mathkimchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After many failures, the fix that works is setting:
`boot.blacklistedKernelModules = [ "psmouse" ];`

which I guess disables support for an old type of mouse that my touchpad was defaulting to after suspends, but now it defaults to a normal touchpad.
