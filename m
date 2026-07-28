From: "whitestrake" <whitestrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resolved: apply transformations to keys within resolved section
Date: Tue, 28 Jul 2026 11:57:28 +0000
Message-ID: <535649.c5103829684@nixpkgs.nixlore.dev>
In-Reply-To: <535649@nixpkgs.nixlore.dev>
References: <535649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535649#issuecomment-5103829684
X-GitHub-Login: whitestrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appreciate the fast responses! I checked the systemd 260.2 parser, and `~` appears to have different semantics here: `DNS=~` is rejected as an invalid server address, while `Domains=~` is normalized to the route-only DNS root, effectively `~.`. In both cases, the presence of the manual setting also stops resolved from consuming the foreign `/etc/resolv.conf`.

Looking at the NixOS renderer, it looks like it might already provide a useful distinction: an empty list naturally emits no assignments, while an empty string emits an explicit empty assignment. That distinction is currently lost for these settings because `concatStringsSep " " []` evaluates to `""`.

Could one possible fix be for `transformSettings` to leave empty lists untouched for `DNS` and `Domains`, while continuing to join non-empty lists? An explicit `""` could then represent the systemd reset if needed.

`FallbackDNS` may need to retain its existing empty-list reset behaviour for compatibility, since an empty fallback list has historically meant disabling the compiled-in fallback servers.
