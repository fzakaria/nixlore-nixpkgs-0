From: "MichailiK" <MichailiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium: fails to use hardware accel / gpu on Wayland in NixOS 25.11
Date: Thu, 07 Aug 2025 06:07:39 +0000
Message-ID: <431637.c3162634892@nixpkgs.nixlore.dev>
In-Reply-To: <431637@nixpkgs.nixlore.dev>
References: <431637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431637#issuecomment-3162634892
X-GitHub-Login: MichailiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out everything is fine actually. After some trial and error, I realized I hit upon a caching issue when using [comma](https://github.com/nix-community/comma) that caused older builds of applications got launched (which in turn broke hardware accel):

```
$ , -x chromium
/nix/store/...chromium-138.0.7204.100/bin/chromium # incorrect

$ nix shell nixpkgs#chromium -c which chromium
/nix/store/...-chromium-138.0.7204.183/bin/chromium # correct

$ , --empty-cache

$ , -x chromium
/nix/store/...-chromium-138.0.7204.183/bin/chromium # now correct after emptying cache
```

I sincerely apologize for the inconvenience. I had never encountered that issue in comma & didn't know it could happen.
