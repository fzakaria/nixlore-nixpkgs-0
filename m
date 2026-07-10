From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cosmic: migrate from gnome-keyring to oo7
Date: Fri, 10 Jul 2026 19:13:37 +0000
Message-ID: <539810.c4938698631@nixpkgs.nixlore.dev>
In-Reply-To: <539810@nixpkgs.nixlore.dev>
References: <539810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539810#issuecomment-4938698631
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fresh-login validation refined the failure:

- The generated PAM stack works: pam_oo7 receives the login secret and oo7 unlocks `/org/freedesktop/secrets/collection/Login`.
- The default alias resolves and the collection is unlocked.
- `kubectl get --raw=/version` still fails when kubelogin writes its Secret Service token cache.
- kubelogin's Linux keyring backend checks the hard-coded `/org/freedesktop/secrets/collection/login` path. oo7 0.6.0 exposes the real collection as `Login`, so the client falls back to `/org/freedesktop/secrets/aliases/default`.
- oo7 0.6.0 registers that alias on D-Bus but does not resolve aliases inside `Unlock`, so the keyring write fails.

The generic fix belongs with the oo7 service/package work in #526624. The upstream oo7 fix is [server: Resolve aliases in set_locked](https://github.com/linux-credentials/oo7/commit/4671c6ac35bc0c7fbb465df33d28361162cbaf32). PR #539810 should remain focused on COSMIC and greetd integration.

Assisted by: GPT-5.6 Luna
