From: "joao-pedro-braz" <joao-pedro-braz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefoxpwa: Error no decoder found for audio/mp4a-latm
Date: Thu, 02 Apr 2026 00:59:28 +0000
Message-ID: <505426.c4173897523@nixpkgs.nixlore.dev>
In-Reply-To: <505426@nixpkgs.nixlore.dev>
References: <505426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505426#issuecomment-4173897523
X-GitHub-Login: joao-pedro-braz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A workaround is to use `overrideAttrs` and include firefox's own libs, seems like some dependencies are missing from the current firefoxpwa derivation?

```nix
programs.firefoxpwa.package = pkgs.firefoxpwa.overrideAttrs (prev: {
    libs = "${pkgs.firefox.libs}:${prev.libs}";
});
```
