From: "zorrobert" <zorrobert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncthing: fix ignorePatterns error
Date: Mon, 09 Mar 2026 21:40:21 +0000
Message-ID: <496885.rc2908084030@nixpkgs.nixlore.dev>
In-Reply-To: <496885.rc2891931293@nixpkgs.nixlore.dev>
References: <496885@nixpkgs.nixlore.dev> <496885.rc2891931293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496885#discussion_r2908084030
X-GitHub-Login: zorrobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix

Sorry I should have clarified that, you have to first declare a folder with ID "test1 test2", rebuild, then remove it from the nix config. On the next rebuild, the syncthing-init service tries to remove the (now unused) folder "test1 test2" as two separate folders, which produces the lines from above.
This is caused by bash loop `for id in ''${stale_${conf_type}_ids}; do`. Because the ID "test1 test2" contains a space, bash will run the loop for both parts of the string when it should only run once for the entire ID.

A test case for this already kindof exists in the [syncthing-many-devices](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/syncthing/many-devices.nix) test. You can change the folder ID on line 122 to any string, but the test will fail if it contains a space. The test fails because the folder was not deleted, due to the issue described above. I'm not sure if we need a new test case or can adjust the one that is already there. @doronbehar do you have input on how this could/should be handled?
