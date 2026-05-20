From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apparmor: non-absolute PAM modulePath "pam_nologin.so" is unsupported
Date: Wed, 20 May 2026 14:06:13 +0000
Message-ID: <513970.c4499211645@nixpkgs.nixlore.dev>
In-Reply-To: <513970@nixpkgs.nixlore.dev>
References: <513970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513970#issuecomment-4499211645
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I'd want to make sure those paths are valid modules in the PAM package.

Doing so before using the paths in other nixos options (such as apparmor) is impossible without IFD, though we could in theory put a check derivation similar to how we already test udev rules before installation. That does however introduce more complexity, for now i'll fix ly and plasma. I am willing to explore more bespoke validation for pam rules though.
