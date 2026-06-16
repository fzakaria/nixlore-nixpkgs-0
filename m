From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yadmMinimal: allow overriding`yadm`'s arguments
Date: Tue, 16 Jun 2026 07:15:20 +0000
Message-ID: <529970.c4715939199@nixpkgs.nixlore.dev>
In-Reply-To: <529970@nixpkgs.nixlore.dev>
References: <529970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529970#issuecomment-4715939199
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, V2 explanation! Unlike my previous thoughts, this works identically whether package.override or callPackage file {} is used.

Take this trivial override in all-packages.nix:
```
  lightdm_qt = lightdm.override { withQt5 = true; };
```
When the user references `pkgs.lightdm_qt`, they are directly interacting with the callPackage of the original `lightdm`. Thus, the user is capable of making their own changes because overrides can be chained indefinitely.

A naive expression of this in by-name land would be like this:
```
# pkgs/by-name/lightdm_qt/package.nix
{
  lightdm,
}:

lightdm.override { withQt5 = true; }
```
However, this blocks the user from overriding via these packages. This is because of the callPackage implicit to the by-name structure: any .overrides land on the parameters of the package.nix file, not of the statement that it generates.

Therefore I think the part of my initial comments relating to migration is correct: we should use this pattern when migrating aliases/overrides like in this example, to avoid breaking users who do `lightdm_qt.override {}`. However, I don't think that we should necessarily do this for every other modifying alias, including this one, because doing so will lock us into providing it in the future. (Whether this is something that is desirable is a topic for wider consultation.)

Treat these as a backwards-compatibility measure, not as the future of all aliases.

(Sorry for rubber-duckying in a random PR comments section! I hope it's slightly insightful, maybe. Moreso it was helpful to me to write and reason this all out.)
