From: "komar007" <komar007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protols: fix well-known types/imports support
Date: Mon, 01 Dec 2025 20:07:33 +0000
Message-ID: <465302.c3598629779@nixpkgs.nixlore.dev>
In-Reply-To: <465302@nixpkgs.nixlore.dev>
References: <465302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465302#issuecomment-3598629779
X-GitHub-Login: komar007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some consideration, I don't like this change.

Even though the well-known *.proto files are unlikely to change, in case they do, it will be incorrect to set their path using `-i`, because it has higher priority than `pkg-config` detection and `pkg-config` detection will work in nixos, as long as protols is run inside a devshell with both `pkg-config` and `protobuf` and it will provide more correct results, i.e. the well-known files will be read from the version of `protobuf` available in the nix-shell, not one hardcoded by us.

I don't think I know how to solve the issue where the implementation detail of protols using `pkg-config` to find the well-known files is not covered by protols's dependencies in the nixpkg, because the right variables necessary for `pkg-config` to find protobuf.pc are only populated when both packages are included in the devshell, so adding a dependency on `pkg-config` to protols does not fix anything. The user is still required to add both to their devshell for this to work. I guess it's not that abnormal after all - many build systems find libraries using `pkg-config` and to use them, a user is required to include both `pkg-config` and required libraries in the devshell.

A consequence of this being as it is, except for the requirement to have both `pkg-config` and `protobuf` "installed" for the well-known types to be taken from environment's `protobuf`, is that the well-known types do not work at all without the right environment set-up (especially relevant for just one-off .proto files opened in an editor, without a devshell that includes `protobuf` and `pkg-config`), but that's a problem on protols' side.

I think it would be best to submit a PR to protols that adds a compile-time env that sets the lowest-priority *.proto files path for distributions to set to point to system-wide installation of `protobuf`. This would essentially be the default path in case the detection does not work. Once this is done, it can be set in nixpkgs to point to `"${pkgs.protobuf}/include"`.
