From: "powerofthe69" <powerofthe69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vintagestory: add update script
Date: Sat, 31 Jan 2026 18:28:43 +0000
Message-ID: <483655.rc2749834708@nixpkgs.nixlore.dev>
In-Reply-To: <483655.patch.e04a480f1173@nixpkgs.nixlore.dev>
References: <483655@nixpkgs.nixlore.dev> <483655.patch.e04a480f1173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483655#discussion_r2749834708
X-GitHub-Login: powerofthe69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix

If the preference is that this package always stays on stable, then this is fine!

But, if we'd like to have this update dynamically regardless of the branch, we could add this here:
`branch = if (lib.strings.hasInfix "-rc" finalAttrs.version) then "unstable" else "stable";`
