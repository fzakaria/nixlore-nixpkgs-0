From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/stage-1-init: looks for swap before mounting filesystems when hibernation is configured
Date: Tue, 13 Jan 2026 06:53:25 +0000
Message-ID: <479485.c3742317003@nixpkgs.nixlore.dev>
In-Reply-To: <479485@nixpkgs.nixlore.dev>
References: <479485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479485#issuecomment-3742317003
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is user error. The `boot.resumeDevice` should not be *the path of the swapfile*, it should be the block device containing the file system containing the swapfile, i.e. `"/dev/disk/by-uuid/ROOT_UUID"`.
