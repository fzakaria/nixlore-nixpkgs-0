From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dfir-ntfs: init at 1.1.19
Date: Tue, 17 Nov 2026 15:57:14 +0000
Message-ID: <456982.rc4602124879@nixpkgs.nixlore.dev>
In-Reply-To: <456982.rc4597475315@nixpkgs.nixlore.dev>
References: <456982@nixpkgs.nixlore.dev> <456982.rc4597475315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456982#discussion_r4602124879
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dfir_ntfs/default.nix b/pkgs/development/python-modules/dfir_ntfs/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  meta = {
> +    description = "NTFS/FAT parser for digital forensics & incident response";
> +    # vsc_mount requires llfuse, which has been removed from nixpkgs as it
> +    # depends on the unmaintained fuse2. Shadow copy mounting is unavailable.
> +    homepage = "https://github.com/msuhanov/dfir_ntfs";

> I would need to create an issue at upstream to fix this, but merging this to nixpkgs first seems to be the best order of operations to me.

Please open an issue upstream first, and then we can discuss whether adding this half-broken package to nixpkgs is still worth it. Upstream doesn't seem to be very active, and if they or anyone else won't provide a fix to this issue, we can consider removing that problematic tool in a `postInstall`, with a comment to upstream's issue.
