From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atticd: use `garage` in the test instead of `minio`
Date: Sat, 21 Feb 2026 09:46:13 +0000
Message-ID: <492528.rc2836028792@nixpkgs.nixlore.dev>
In-Reply-To: <492528.patch.846b1a7097bb@nixpkgs.nixlore.dev>
References: <492528@nixpkgs.nixlore.dev> <492528.patch.846b1a7097bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492528#discussion_r2836028792
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/atticd.nix b/nixos/tests/atticd.nix
> @@ -49,6 +50,24 @@ in
>          inherit environmentFile;
>        };
>  
> +      systemd.services.fake-s3-for-test = {

Can we place this in a server VM in a  `rclone.nix` (doesn't need a elaborate test to [check if the Rclone client itself works](https://help.ovhcloud.com/csm/en-gb-public-cloud-storage-s3-rclone)).

We can then include this in another tests that need S3 similar to what I made with https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/xmpp/go-sendxmpp-listen.nix
