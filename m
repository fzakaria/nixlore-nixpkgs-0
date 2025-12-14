From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linphonePackages.linphone-desktop: build failure on linux-x86_64
Date: Sun, 14 Dec 2025 16:41:17 +0000
Message-ID: <470112.c3651629981@nixpkgs.nixlore.dev>
In-Reply-To: <470112@nixpkgs.nixlore.dev>
References: <470112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470112#issuecomment-3651629981
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like linphone gitlab is slow or throttled or something. I tried rebuilding a couple times and was able to get past the failure to connect. Then I got a wrong hash error that I solved with

```
  linphonePackages.overrideScope (_: _: {
    linphoneSdkHash = "sha256-YG+GF6En1r8AYoIj7E5hqPcmXidMmO0ZKVx/YC5w55I=";
  });
```

I made a PR to upstream this https://github.com/NixOS/nixpkgs/pull/470785
