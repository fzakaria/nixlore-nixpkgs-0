From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchNextcloudApp: add sha512
Date: Wed, 27 Aug 2025 15:56:12 +0000
Message-ID: <435930.rc2304461659@nixpkgs.nixlore.dev>
In-Reply-To: <435930.rc2304411318@nixpkgs.nixlore.dev>
References: <435930@nixpkgs.nixlore.dev> <435930.rc2304411318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435930#discussion_r2304461659
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchnextcloudapp/default.nix b/pkgs/build-support/fetchnextcloudapp/default.nix

This makes heavy use of the feature of attrsets where the name being null means it's not in the attrset.

https://nix.dev/manual/nix/2.30/language/syntax#attrs-literal

> In the special case where an attribute name inside of a set declaration evaluates to `null` (which is normally an error, as `null` cannot be coerced to a string), that attribute is simply not added to the set:
>
> `{ ${if foo then "bar" else null} = true; }`
>
> This will evaluate to `{}` if `foo` evaluates to `false`.
