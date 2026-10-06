From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.licenses: Change SPDX exception handling
Date: Tue, 06 Oct 2026 13:53:22 +0000
Message-ID: <569454.rc4196114226@nixpkgs.nixlore.dev>
In-Reply-To: <569454.patch.27afc5e29096@nixpkgs.nixlore.dev>
References: <569454@nixpkgs.nixlore.dev> <569454.patch.27afc5e29096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569454#discussion_r4196114226
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses/helpers.nix b/lib/licenses/helpers.nix
> @@ -17,7 +17,7 @@ let
>        else
>          throw "Unknown license operator"
>      else if license.licenseType == "exception" then
> -      evaluateSubProperty license.license && evaluateSubProperty license.exception
> +      evaluateSubProperty license.exception

Not sure how good this would interact with `allowedLicenses` and `blockedLicenses`.

Maybe creating a `mkException` and overwriting `free` and `redistributable` here would be the better case.
