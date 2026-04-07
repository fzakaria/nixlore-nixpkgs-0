From: "Nadim147c" <Nadim147c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] morphe-cli: init at 1.9.0
Date: Tue, 07 Apr 2026 12:15:28 +0000
Message-ID: <486632.rc3044899307@nixpkgs.nixlore.dev>
In-Reply-To: <486632.patch.74b4365a2d17@nixpkgs.nixlore.dev>
References: <486632@nixpkgs.nixlore.dev> <486632.patch.74b4365a2d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486632#discussion_r3044899307
X-GitHub-Login: Nadim147c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/morphe-cli/package.nix b/pkgs/by-name/mo/morphe-cli/package.nix

Consider using `finalAttr.<pname|version>`:
```nix
}:
stdenv.mkDerivation (finalAttr: {
  pname = "morphe-cli";
  version = "1.6.3";

  src = fetchurl {
    url = "https://github.com/MorpheApp/morphe-cli/releases/download/v${finalAttr.version}/morphe-cli-${finalAttr.version}-all.jar";
    hash = "sha256-7LVDCdqI8RldX4ZdO3qLy4ublbcLKqfWz47qOHJr1Vk=";
  };
```
Also update the version from 1.6.0 to 1.6.3.
