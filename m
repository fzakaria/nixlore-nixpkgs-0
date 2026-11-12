From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonobus: patch failing versioninfo
Date: Thu, 12 Nov 2026 18:30:15 +0000
Message-ID: <582624.c6832384749@nixpkgs.nixlore.dev>
In-Reply-To: <582624@nixpkgs.nixlore.dev>
References: <582624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582624#issuecomment-6832384749
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about going with:

```nix
 cmakeFlags = [
   (lib.cmakeFeature "CMAKE_CXX_STANDARD" "17")
   (lib.cmakeBool "CMAKE_CXX_STANDARD_REQUIRED" true)
 ];
```

instead of a patch?

This avoids having to carry a patch and remove it.
