From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add rule for `pam_umask`
Date: Wed, 31 Dec 2025 17:59:32 +0000
Message-ID: <464322.c3702612217@nixpkgs.nixlore.dev>
In-Reply-To: <464322@nixpkgs.nixlore.dev>
References: <464322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464322#issuecomment-3702612217
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That holds for this PR as well: You can enable/disable umask per-service by setting config.security.pam.services.<service>.rules.session.umask.enable, which defaults to the value of config.security.pam.enableUMask. Should I also add an option in pamOpts to make it a bit shorter e.g. config.security.pam.services.<service>.enableUMask?

Sorry for the late response, but: Yes, adding an option to `pamOpts` (as you've now done) is the right way to do this.

The `rules` interface is experimental and fine-grained. You can think of `rules` as being a bit like `systemd.services` or `environment.etc`. It's a low-level interface for defining PAM rulesets. Meanwhile things like `services.nginx` or `programs.ssh` are the higher-level interfaces that offer whole features. That's what `pamOpts` is about.

---

Continuing this discussion:

> To preserve the existing behavior, the PAM module is gated behind a new `security.pam.enableUMask` option (which defaults to `false`).

> I'm wondering if it's better to enable `pam_umask` by default, but switch the default umask setting.

Double-check me on this, but: I think it's fine to merge this with `enableUMask` defaulting to `false` _even if_ we later decide that we want to enable it by default, because `false` is equivalent to the current state. We can tackle the idea of changing the default umask value separately.
