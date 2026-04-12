From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Sun, 12 Apr 2026 20:58:14 +0000
Message-ID: <506150.c4232733563@nixpkgs.nixlore.dev>
In-Reply-To: <506150@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#issuecomment-4232733563
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtomvan isn't it sufficient (and more localized) to keep the `wrapInFHSEnv` flag, allowing people to create (un)wrapped packages with `.override`? I thought you could have two different builds sitting next to each other like so:

```
mpm = pkgs.mpm;
mpm_unwrapped = pkgs.mpm.override {wrapInFHSEnv = false};
```
