From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfcraft: 0.14.0 -> 0.19.0
Date: Sun, 01 Nov 2026 21:34:29 +0000
Message-ID: <581696.c6564207775@nixpkgs.nixlore.dev>
In-Reply-To: <581696@nixpkgs.nixlore.dev>
References: <581696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581696#issuecomment-6564207775
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that the best way of approaching this is directly resolving this upstream.
A hacky and probably a really bad idea might be to disable this directly as a postPatch in our derivation:
```
          substituteInPlace apps/pdfcraft/src/main.rs \
            --replace-fail 'app.set_startup_update_check(true);' 'app.set_startup_update_check(false);'
```
This should also work for the present time, but it will increase the update maintenance burden from now on to check if the patch is still applying and to always confirm that the original issue hasn't been resolved yet...

On the upside, this would still allow us to update the packages without having the problematic pop-up for every single application start-up until this issue is discussed and resolved upstream.
