From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "emacsPackages.wat-mode: switch to `nix-update-script`"
Date: Sat, 08 Aug 2026 17:30:44 +0000
Message-ID: <550498.c5227284309@nixpkgs.nixlore.dev>
In-Reply-To: <550498@nixpkgs.nixlore.dev>
References: <550498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550498#issuecomment-5227284309
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `unstableGitUpdater` with `emacsPackages.wat-mode` and `emacsPackages.manualPackages.wat-mdoe` gives me the same result.  Maybe you forget to restore `wat-mode/package.nix` before each run?

---

About the "wrong hash":

That "wrong hash" is an implementation detail of in-tree updaters, see https://github.com/NixOS/nixpkgs/blob/5df7247d4905e42a4ddace7eb28ae4a0aedabd01/pkgs/common-updater/scripts/update-source-version#L200

You should already notice that the update _fails_ with an error message.  I do not quite understand what you are trying to get from the hash changed by a _failed_ update.

---

To sum up, there is nothing that does not work.
