From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: enable libudev support in userspace
Date: Sat, 24 Oct 2026 09:53:04 +0000
Message-ID: <578121.c6382771995@nixpkgs.nixlore.dev>
In-Reply-To: <578121@nixpkgs.nixlore.dev>
References: <578121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578121#issuecomment-6382771995
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed, `systemdLibs` is sufficient for linking libudev. I reused the existing `systemdMinimal` argument, which is also used for the `vdev_id` helper executable. The update keeps that helper dependency and adds `systemdLibs` to userspace `buildInputs`; its libraries-only definition is [here](https://github.com/NixOS/nixpkgs/blob/99daddf339ad511fa41bef74d8c66c3115da0d4a/pkgs/top-level/all-packages.nix#L7690-L7694).
