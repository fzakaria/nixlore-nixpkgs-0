From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] voiceio: init at 1.17.2
Date: Mon, 09 Nov 2026 19:27:48 +0000
Message-ID: <585022.rc4517009256@nixpkgs.nixlore.dev>
In-Reply-To: <585022.patch.a0346f9c3681@nixpkgs.nixlore.dev>
References: <585022@nixpkgs.nixlore.dev> <585022.patch.a0346f9c3681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585022#discussion_r4517009256
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voiceio/package.nix b/pkgs/by-name/vo/voiceio/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +  version = "1.17.2";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "Hugo0";
> +    repo = "voiceio";
> +    tag = "v${version}";
> +    hash = lib.fakeHash;

You'll need to run `nix build .#voiceio` twice in the root of the repo. The first time it will give you the correct hash string to paste here. The 2nd time it should build and you can inspect the resulting tree and functionally test the program by looking into `./result` (which is a symlink to the store path). If it doesn't build successfully, understand the error message and work from there.
