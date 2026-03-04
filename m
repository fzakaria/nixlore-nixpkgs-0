From: "ckgxrg-salt" <ckgxrg-salt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] commet-chat: init at 0.4.2+hotfix.2
Date: Wed, 04 Mar 2026 15:01:31 +0000
Message-ID: <491888.rc2884295376@nixpkgs.nixlore.dev>
In-Reply-To: <491888.rc2883773734@nixpkgs.nixlore.dev>
References: <491888@nixpkgs.nixlore.dev> <491888.rc2883773734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491888#discussion_r2884295376
X-GitHub-Login: ckgxrg-salt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/commet-chat/package.nix b/pkgs/by-name/co/commet-chat/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +    sha256 = "sha256-lRfymTSfoNUtR5tSUiAptAvrrTwbB8p+SaYQeOevMzA=";
> +  };
> +in
> +flutter341.buildFlutterApplication rec {
> +  pname = "commet-chat";
> +  version = "0.4.0";
> +  # Needed because of the build flag
> +  rev = "c8ea124";

Sorry, I don't quite get it.
Do you mean something like this?
```nix
  version = "0.4.0";
  # Needed because of the build flag
  rev = "c8ea124";

  src = fetchFromGitHub {
    owner = "commetchat";
    repo = "commet";
    rev = "v${version}";
    hash = "sha256-rXUUyHhBO7onKyZ04h7nG+FV1M/0Q+zLAMjo8RhD4g8=";
    fetchSubmodules = true;
  };
```

Dynamically parsing a version tag like "0.4.0" to a git hash "c8ea124" seems going to be complex, and it introduces `git` as a dependency.
"c8ea124" here is just a string that will be shown in commet's about page, it's not relevant to the source to be downloaded.
