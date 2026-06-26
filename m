From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] {stdenv,darwin.*,apple-sdk,ld64}: drop `x86_64-darwin` support
Date: Fri, 26 Jun 2026 11:34:53 +0000
Message-ID: <535508.rc3481107567@nixpkgs.nixlore.dev>
In-Reply-To: <535508.rc3480816800@nixpkgs.nixlore.dev>
References: <535508@nixpkgs.nixlore.dev> <535508.rc3480816800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535508#discussion_r3481107567
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/metadata/disallowed-packages.json b/pkgs/by-name/ap/apple-sdk/metadata/disallowed-packages.json
> @@ -36,12 +36,6 @@
>        "system/libcorecrypto*"
>      ]
>    },
> -  {
> -    "package": "Csu",

I packaged it because we did before, and it was a leaf source release package we could continue to build and use after the SDK update.

I checked the SDK shipped with Xcode 26.5. It still has the Csu object files. I haven’t checked Xcode 27 (because I’m not installing any beta stuff right now), which increases the minimum deployment target to 11.0, so they may be gone there. Regardless, we probably want to keep removing these files for now.
