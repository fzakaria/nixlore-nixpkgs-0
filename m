From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/security/pam: disabling login.u2fAuth has no effect on tuigreet
Date: Tue, 21 Oct 2025 23:28:42 +0000
Message-ID: <454116.c3429921138@nixpkgs.nixlore.dev>
In-Reply-To: <454116@nixpkgs.nixlore.dev>
References: <454116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454116#issuecomment-3429921138
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

greetd does not use the `login` PAM service. Instead, it uses its own `greetd` service. In the config example you gave, you should be able to set `security.pam.services.greetd.u2fAuth = false;` to get the desired behavior.

It is a little counterintuitive that PAM services are typically configured independently in NixOS. Other distros `include` or `substack` the `login` service so that the same file can be used to configure multiple login-related services. This is something I'd like to change, but it's not an easy change to make.

So, I don't think this is a bug, but I do see how it can be confusing. Let me know if that config tweak fixes your issue.
