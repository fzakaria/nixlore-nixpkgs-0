From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lix: fail hard when auto-allocate-uids enabled, but experimental feature isn't
Date: Sat, 24 Jan 2026 10:32:43 +0000
Message-ID: <483319.c3794430982@nixpkgs.nixlore.dev>
In-Reply-To: <483319@nixpkgs.nixlore.dev>
References: <483319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483319#issuecomment-3794430982
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to enable the `auto-allocate-uids` setting without the experimental feature, I can observe a build failure:
```
Validating generated nix.conf
error: Ignoring setting 'auto-allocate-uids' because experimental feature 'auto-allocate-uids' is not enabled
```
You probably have `nix.checkConfig` disabled, otherwise it should fail the same way. I think it would be preferable to make this setting less needed rather than piling up special-case checks.
