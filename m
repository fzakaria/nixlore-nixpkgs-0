From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apparmor: non-absolute PAM modulePath "pam_nologin.so" is unsupported
Date: Wed, 20 May 2026 11:17:16 +0000
Message-ID: <513970.c4497803151@nixpkgs.nixlore.dev>
In-Reply-To: <513970@nixpkgs.nixlore.dev>
References: <513970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513970#issuecomment-4497803151
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @Majiir for PAM

https://github.com/NixOS/nixpkgs/blob/d233902339c02a9c334e7e593de68855ad26c4cb/nixos/modules/services/display-managers/plasma-login-manager.nix#L86-L214

This likely broke in https://github.com/NixOS/nixpkgs/commit/4b864991aa141958fc701e4925527fbf45ff1bf0 (i did not bisect). For unstructured pam rules, no apparmor profiles were created. The structured pam rules now get checked by the apparmor code branch for absolute module paths, which we do not have consistently. Both `ly` and `plasma-login-manager` seem affected.

What is the best way to resolve this? Just fix the modules for `ly` and `plasma-login-manager`? Do we also put an assertion in the module path option to force absolute paths?
