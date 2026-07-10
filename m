From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/oo7-service: init
Date: Fri, 10 Jul 2026 21:28:39 +0000
Message-ID: <526624.c4939680201@nixpkgs.nixlore.dev>
In-Reply-To: <526624@nixpkgs.nixlore.dev>
References: <526624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526624#issuecomment-4939680201
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fresh-login validation shows that the PAM plumbing works, but the packaged oo7 0.6.0 daemon still breaks kubelogin's Secret Service keyring backend.

The default collection is unlocked after login. kubelogin's Linux backend first checks the hard-coded `/org/freedesktop/secrets/collection/login` path; oo7 exposes the real collection as `Login`, so it falls back to `/org/freedesktop/secrets/aliases/default`. oo7 0.6.0 registers that alias on D-Bus but does not resolve aliases inside `Unlock`, causing the token-cache write to fail.

The generic fix belongs in this oo7 service/package PR, either by carrying the upstream patch until the next oo7 release or by updating to a release that contains it: [server: Resolve aliases in set_locked](https://github.com/linux-credentials/oo7/commit/4671c6ac35bc0c7fbb465df33d28361162cbaf32).

A useful regression test is a fresh PAM login followed by a Secret Service client write/read through the default collection alias.

Assisted by: GPT-5.6 Luna
