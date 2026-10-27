From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation.containers: use stable symlink for catatonit init_path
Date: Tue, 27 Oct 2026 12:48:50 +0000
Message-ID: <535528.rc4388838569@nixpkgs.nixlore.dev>
In-Reply-To: <535528.r5667228503@nixpkgs.nixlore.dev>
References: <535528@nixpkgs.nixlore.dev> <535528.r5667228503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535528#discussion_r4388838569
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1488,6 +1488,7 @@ in
>    pocket-id = runTest ./pocket-id.nix;
>    podman = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./podman/default.nix { };
>    podman-dns = runTest ./podman/dns.nix;
> +  podman-init-path = handleTestOn [ "x86_64-linux" ] ./podman/init-path.nix { };

1. this should be using runTest
2. why only x86_64-linux?
3. the podman test already tests that a container run with `--init` works.
