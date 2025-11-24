From: "aionescu" <aionescu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add rule for `pam_umask`
Date: Mon, 24 Nov 2025 16:01:13 +0000
Message-ID: <464322.c3571540862@nixpkgs.nixlore.dev>
In-Reply-To: <464322@nixpkgs.nixlore.dev>
References: <464322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464322#issuecomment-3571540862
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reply @Majiir!

> Ideally, every rule is controlled by an option in `pamOpts` so that the rules can be easily controlled per PAM service. The default for that option can be tied to the value of the top-level option.

That holds for this PR as well: You can enable/disable `umask` per-service by setting `config.security.pam.services.<service>.rules.session.umask.enable`, which defaults to the value of `config.security.pam.enableUMask`. Should I also add an option in `pamOpts` to make it a bit shorter e.g. `config.security.pam.services.<service>.enableUMask`?

> Which PAM services should have `pam_umask`? Is it all of them, or just `login`, or some other set? How do other distros do it?

Good question. The `autoOrderRules` list seems to be added it to all services by default, what's the best way to restrict it to just `login`? Is it sufficient to add `&& cfg.name == "login"` to the default value of `enable`?

Most tutorials only mention adding the module to `login`, so it might be enough. I'll also test what happens when logging in through SDDM and SSH when I enable it just for the `login` service.

> I'd like to continue the discussion in https://github.com/NixOS/nixpkgs/issues/346922 about rollout options. I'm wondering if it's better to enable `pam_umask` by default, but switch the default umask setting. I need to learn more about how umask is typically configured and used.

See my reply there as well.
