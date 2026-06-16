From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: d2: libgbm in buildInputs without isLinux guard causes evaluation failure on aarch64-darwin
Date: Tue, 16 Jun 2026 13:26:13 +0000
Message-ID: <515101.c4719248559@nixpkgs.nixlore.dev>
In-Reply-To: <515101@nixpkgs.nixlore.dev>
References: <515101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515101#issuecomment-4719248559
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for checking! I think I found it, I have `allowUnsupportedSystem = true;`. In that case, `libdrm.meta.available` evaluates to true. While searching what it does, I also stumbled on `availableOn`: 

```
lib.meta.availableOn stdenv.hostPlatform libdrm
```

that one correctly avoids pulling in libdrm on darwin, even with `allowUnsupportedSystem = true`. But I'm not sure if it makes sense.
