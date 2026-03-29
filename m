From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove aes_generic usage
Date: Sun, 29 Mar 2026 21:48:57 +0000
Message-ID: <504812.c4151156167@nixpkgs.nixlore.dev>
In-Reply-To: <504812@nixpkgs.nixlore.dev>
References: <504812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504812#issuecomment-4151156167
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that deprecating available options when they become unused is better UX than breaking, especially in cases like these where it is not particularly relevant to a user that this change is happening.

This isn't an option we are removing though. I honestly think the error the user would get if they were manually specifying `aes_generic` in the `cryptoModules` option for a 7.0 or greater kernel is nicer as this:

```
modprobe: FATAL: Module aes_generic not found in directory /nix/store/...-linux-7.0-rc4-modules/lib/modules/7.0.0-rc4
```

than an eval error. It brings the user much closer to the place where the error is actually happening, plus it tells them exactly where to look for the kernel modules that are available (the output path of the kernel modules for their kernel build).
