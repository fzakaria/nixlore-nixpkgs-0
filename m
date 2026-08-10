From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linphone: Creates Broken Desktop Entry
Date: Mon, 10 Aug 2026 17:40:41 +0000
Message-ID: <551204.c5243798909@nixpkgs.nixlore.dev>
In-Reply-To: <551204@nixpkgs.nixlore.dev>
References: <551204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551204#issuecomment-5243798909
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There doesn't seem to be an option for this. But I wouldn't be too opposed to just patching this call out.

https://gitlab.linphone.org/BC/public/linphone-desktop/-/blob/92320d862858f88e3359ac74c79572cd8a41ed25/Linphone/core/App.cpp#L353

It seems to primarily be useful when running without properly installing.

There is one functional justification for generating it per-user. It seems that this is used for persisting the "Start Minimized" option rather than storing it as a regular application preference. (https://gitlab.linphone.org/BC/public/linphone-desktop/-/blob/92320d862858f88e3359ac74c79572cd8a41ed25/Linphone/core/App.cpp#L1625).

So Pros:

1. Start minimized works without tweaking the implementation.

Cons:

1. Currently being generated wrong.
2. Even if generated "right" it would break when linphone is uninstalled (or if it points to the Nix store directly if that path is garbage collected).
3. Duplicates data and icons in each user's directory (although they are admittedly small so not a major issue).
