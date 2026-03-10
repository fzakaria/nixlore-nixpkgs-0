From: "zorrobert" <zorrobert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncthing: fix ignorePatterns error
Date: Tue, 10 Mar 2026 12:38:42 +0000
Message-ID: <496885.rc2911458926@nixpkgs.nixlore.dev>
In-Reply-To: <496885.rc2908100287@nixpkgs.nixlore.dev>
References: <496885@nixpkgs.nixlore.dev> <496885.rc2908100287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496885#discussion_r2911458926
X-GitHub-Login: zorrobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix

In addition to that, the IDs have to be encoded before they are written to the ${stale_${conf_type}_ids} variable.
Lets say we have two folders to remove, with the IDs "test1 test2" and "DeleteMe".
The Variable `${stale_${conf_type}_ids}` will contain "test1 test2 DeleteMe". The Bash loop splits the string on spaces, so it runs 3 times in total and tries to delete the folders "test1", "test2" and "DeleteMe". Because of that split, "test1 test2" won't be deleted.

The fix is to encode the IDs in jq (Line 289):
```suggestion
                '[.[].${s.GET_IdAttrName}] - $new_ids | .[]|@uri'
```
By encoding the ID before it is written to the variable, we get "test1%20test2 DeleteMe". The loop still splits on spaces, but because the space in the ID is encoded, the loop only runs 2 times, for "test1%20test2" and "DeleteMe". This solves the issue and leads to the correct removal of both folders.
