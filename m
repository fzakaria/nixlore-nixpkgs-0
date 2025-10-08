From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: fix clang builds
Date: Wed, 08 Oct 2025 10:45:41 +0000
Message-ID: <449689.rc2413435397@nixpkgs.nixlore.dev>
In-Reply-To: <449689.rc2413082007@nixpkgs.nixlore.dev>
References: <449689@nixpkgs.nixlore.dev> <449689.rc2413082007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449689#discussion_r2413435397
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/patches/3.0-clang-tests-sincos.patch b/pkgs/development/libraries/gtk/patches/3.0-clang-tests-sincos.patch

@jtojnar Yes, so when building `gtk3-x11` for some reason `HAVE_SINCOS` evaluates to true on Clang (I am aware it's a GNU extension, not sure it got added to LLVM/Clang at some point),  so I had to manually exclude it by saying:

```c
#if defined(HAVE_SINCOS) && !defined(__clang__)
// [...]
```

That's the main difference between the upstream patch and mine
