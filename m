From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: 25.9.0 -> 25.11.0
Date: Tue, 04 Nov 2025 20:57:13 +0000
Message-ID: <448102.c3487986500@nixpkgs.nixlore.dev>
In-Reply-To: <448102@nixpkgs.nixlore.dev>
References: <448102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448102#issuecomment-3487986500
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for that @Yash-Garg! Not sure why the CI is complaining about `darwin.cctools` not existing, builds fine on my MacBook.

Your sandbox may be disabled. IIRC this is disabled on Mac by default, or am I mistaken? In either case we should then probably add `darwin.cctools` like:

```
buildInputs = /*[ ... ]*/ ++ lib.optional stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
    darwin.cctools
    # not sure what else is needed
  ]);
```
