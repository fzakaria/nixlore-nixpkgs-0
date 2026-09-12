From: "seriouscoder43" <seriouscoder43@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: Microphone and speaker mute LEDs stop following mute state after suspend
Date: Sat, 12 Sep 2026 16:02:32 +0000
Message-ID: <560507.c5647018359@nixpkgs.nixlore.dev>
In-Reply-To: <560507@nixpkgs.nixlore.dev>
References: <560507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/560507#issuecomment-5647018359
X-GitHub-Login: seriouscoder43
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe my Nix store somehow becoming corrupt triggered the issue at some point. After changing the kernel to latest, I noticed that the `sleep 1; alsactl init`  post-resume hook has become the culprit instead of the fix. After removing the hook I verified no issue exists with default kernel either, now 6.18.50
