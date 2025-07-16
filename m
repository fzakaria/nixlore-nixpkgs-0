From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pam/gdm-password: Unable to set `pam` `failDelay` for `gdm-password`
Date: Wed, 16 Jul 2025 22:11:22 +0000
Message-ID: <425827.c3081358588@nixpkgs.nixlore.dev>
In-Reply-To: <425827@nixpkgs.nixlore.dev>
References: <425827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425827#issuecomment-3081358588
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report.

There are two problems here:

1. `gdm-password` uses `text` rather than setting up rules that are rendered to text. This is what prevents you from making any changes at all. I have a PR open to fix this: https://github.com/NixOS/nixpkgs/pull/420889

2. `gdm-password` doesn't use the default rule stack. What I mean by that is: Even after that PR merges, the `gdm-password` service is set up to only add the `include`/`substack` rules for `login`, and won't add the `pam_faildelay` rule even if you enable the `failDelay` option. Fixing this will require mirroring the `login` service settings to `gdm-password`, or something similar.

As a workaround, you can configure `security.pam.services.login.failDelay` and that should also affect `gdm-password`.
