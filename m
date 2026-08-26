From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Handling the loss of overridability during by-name migrations
Date: Wed, 26 Aug 2026 19:50:02 +0000
Message-ID: <537188.c5430319492@nixpkgs.nixlore.dev>
In-Reply-To: <537188@nixpkgs.nixlore.dev>
References: <537188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537188#issuecomment-5430319492
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After thinking about it on and off for a bit (since this issue was opened), I think 3 is probably the best as-proposed. Though this all comes back to the unfortunate design of Nixpkgs conflating package inputs with configuration inputs, and having no separation of public and private API for package function.

Here are some other ways I thought about:
https://github.com/RossSmyth/nixpkgs-config-api

tl;dr:

1. new API that is something like `my-package.withBikeshed { withFoo = true; }` that is basically like `override`, but propagates through calls and is scoped to only configuration parameters

2. The same API but with an addition of configuration combinators for end-users who just need to turn on/off one or two options. (`my-package.withFoo true`)

Main problem I have with this idea is that there is not a good way to inspect what types are, or what the defaults are. I have another idea for how to go about that but needs for thinking and coding. Edit: I pushed an API that has type data, though it uses `lib.options` and `lib.types` which are pretty heavy for what it does.
