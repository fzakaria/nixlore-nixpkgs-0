From: "WheelsForReals" <WheelsForReals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: droidcam-obs: plugin doesn't load because of libvacodec version too high
Date: Mon, 08 Dec 2025 01:14:43 +0000
Message-ID: <468755.c3624048457@nixpkgs.nixlore.dev>
In-Reply-To: <468755@nixpkgs.nixlore.dev>
References: <468755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468755#issuecomment-3624048457
X-GitHub-Login: WheelsForReals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this override work for you? The latest commit has support for libavcodec 62 but there hasn't been a release with it yet.

```nix
(
  (pkgs.obs-studio-plugins.droidcam-obs.override {
    ffmpeg_7 = pkgs.ffmpeg;
  }).overrideAttrs
  (prev: {
    version = "2.4.2-unstable-2025-10-14";

    src = pkgs.fetchFromGitHub {
      owner = "dev47apps";
      repo = "droidcam-obs-plugin";
      rev = "161cb95b8dc5fe77185e52a9783dc45c6d137165";
      sha256 = "sha256-3GClykaJjjmasEnSVGU5jnz+xoznaSYTxBz7jkhj0m4=";
    };
  })
)
```
