From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redis: 8.2.3 -> 8.6.3, adopt
Date: Fri, 10 Apr 2026 02:55:33 +0000
Message-ID: <508449.c4219769599@nixpkgs.nixlore.dev>
In-Reply-To: <508449@nixpkgs.nixlore.dev>
References: <508449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508449#issuecomment-4219769599
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like this?

```
substituteInPlace src/modules/Makefile modules/vector-sets/Makefile tests/modules/Makefile \
  --replace-fail 'LIBS = -L /Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/lib -lsystem' \
    'LIBS = -L ${apple-sdk.sdkroot}/usr/lib -lSystem'
```

Disclaimer: googled this. I don't have a mac.
