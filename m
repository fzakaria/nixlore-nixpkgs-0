From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim: 9.2.0340 -> 9.2.0341
Date: Fri, 01 May 2026 17:16:18 +0000
Message-ID: <514503.rc3174276156@nixpkgs.nixlore.dev>
In-Reply-To: <514503.patch.675c7db01fd7@nixpkgs.nixlore.dev>
References: <514503@nixpkgs.nixlore.dev> <514503.patch.675c7db01fd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514503#discussion_r3174276156
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/common.nix b/pkgs/applications/editors/vim/common.nix

We need to update the hash when changing `rev` (which changes here because you updated `version` which gets interpolated into `rev`.)

To find the right hash value, temporarily replace it with an empty string (`""`). Then build `vim` from your thusly-modified local nixpkgs clone. This will result in an error message from which you can get the actual hash.
