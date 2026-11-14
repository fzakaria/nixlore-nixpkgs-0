From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ca: set {NIX_,}SSL_CERT_FILE
Date: Sat, 14 Nov 2026 02:09:51 +0000
Message-ID: <578494.c6869953143@nixpkgs.nixlore.dev>
In-Reply-To: <578494@nixpkgs.nixlore.dev>
References: <578494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578494#issuecomment-6869953143
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not convinced this is safe in the current version.

---

There may be scenarios where `/etc/` bundle is not available, e.g. if the service is confined (`RootDirectory`).

A user may have the variable [specifically](https://github.com/mdlayher/homelab/blob/3b66d30aa805bbc83abba18607b376d0d01ca6b6/nixos/servnerr-4/rclone-backup.nix#L244) pointing to a different bundle to make the confined service work, but if we override it with a drop-in, their `Environment` won't have an impact. **This will probably be addressed if Sandro's `globalEnvironment` suggestion is adopted.**

---

Since you are setting these variables unconditionally, users with a custom `SSL_CERT_FILE` set (like the linked example above) will lose their override because `NIX_SSL_CERT_FILE` _may_ take precedence (depending on whether a particular SSL library was patched to honor `NIX_` variable, or not).

It would be saf-_er_ if we would avoid setting the variables if any of the two are detected in `Environment`.

Obviously, this would complicate the implementation - since now we would have to peek into the environment at eval time. And while it would _mostly_ work, it would not be exhaustive regardless (e.g. `EnvironmentFile` is not available at this point). (One can go further and detect it at runtime - which is what I'm [doing](https://github.com/nix-darwin/nix-darwin/pull/1881/changes#diff-d6a65e458ec6a19bff154f4084e89b50bbfd0a02f657f7a6b588b146872f2d3aR27) in nix-darwin counterpart... But it's a lot more work.)

---

How far one has to go to support these situations is of course debatable, so I'm leaving this for consideration, not as a blocking comment.
