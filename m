From: "agowa" <agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: default for users.users.<name>.autoSubUidGidRange incorrect
Date: Wed, 05 Nov 2025 01:25:22 +0000
Message-ID: <459079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459079
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, the default value for `users.users.<name>.autoSubUidGidRange` and `users.extraUsers.<name>.autoSubUidGidRange` is currently listed incorrectly
https://search.nixos.org/options?channel=25.05&query=users.*users.%3Cname%3E.autoSubUidGidRange

According to the code it defaults to true for regular users when no explicit ranges are defined:
https://github.com/NixOS/nixpkgs/blob/nixos-25.05/nixos/modules/config/users-groups.nix#L493-L494

(This probably needs to into a separate issue over at nixpkgs, but also having some information about how the allocation algorithm works within the description would be great too. Is it the common `(uid + 1) * 65536` and `(usersPrimaryGid + 1) * 65536` that often gets used at other places like e.g. LDAP directories? Or how does NixOS do it?)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/459079
