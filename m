From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calibre: 8.16.2 -> 9.4.0; python3.13 -> python3.14; fix build
Date: Mon, 02 Mar 2026 16:38:26 +0000
Message-ID: <494483.rc2873440603@nixpkgs.nixlore.dev>
In-Reply-To: <494483.rc2871326909@nixpkgs.nixlore.dev>
References: <494483@nixpkgs.nixlore.dev> <494483.rc2871326909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494483#discussion_r2873440603
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix

I am not aware of a flag for `nixpkgs-review`, but you can do something like `nix eval .#calibre.patches` to get the derivations for the patch, and then use `nix build --rebuild` on the derivations to see if the hash is still correct.

We should maybe change the names to include the relevant variables, in order to catch hash mismatches easier in the future, for example like this:
```diff
- name = "0007-Hardening-Qt-code.patch";
+ name = "0007-Hardening-Qt-code-${debian-source}-${finalAttrs.version}.patch";
```
