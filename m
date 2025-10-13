From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rapidjson (march)
Date: Mon, 13 Oct 2025 14:39:14 +0000
Message-ID: <451374.c3397806218@nixpkgs.nixlore.dev>
In-Reply-To: <451374@nixpkgs.nixlore.dev>
References: <451374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451374#issuecomment-3397806218
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can override rapidjson with a [nixpkgs overlay](https://wiki.nixos.org/wiki/Overlays#In_NixOS).

something like
```nix
final: prev: {
  rapidjson = prev.rapidjson.overrideAttrs (base: {
    doCheck = false;
  });
}
```
should do it.
