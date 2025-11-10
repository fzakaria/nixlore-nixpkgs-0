From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_androidenv.emulateApp:_default_argument_values_cause_?= =?utf-8?q?=E2=80=9CError:_Package_path_is_not_valid._Valid_system_image_p?= =?utf-8?q?aths_are:_null=E2=80=9D?=
Date: Mon, 10 Nov 2025 21:35:19 +0000
Message-ID: <460128.c3513982739@nixpkgs.nixlore.dev>
In-Reply-To: <460128@nixpkgs.nixlore.dev>
References: <460128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460128#issuecomment-3513982739
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll be more clear:
> I'm on `x86_64-linux`.
> So I set `abiVersion = "x86_64";` and it runs because a) the architecture is supported to be run directly on my system and b) it's an architecture that has a corresponding system image.

Let’s say that I’m on `x86_64-linux`, and I do this:
```nix
# This file is dedicated to the public domain using 🅭🄍1.0:
# <https://creativecommons.org/publicdomain/zero/1.0>.
let
  nixpkgsCommit = "876410c9740173fd940a8f59e74b19f0e07c9fcc";
  nixpkgsDirectory = builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
    sha256 = "1g2443mw22i6kl8zfcqincrm90gzjviklvj5cs4p6wlh34kq5rrs";
  };
  pkgs = import nixpkgsDirectory {
    config = {
      allowUnfree = true;
      android_sdk.accept_license = true;
    };
  };
in
pkgs.androidenv.emulateApp {
  name = "test-androidenv-emulateApp";
  platformVersion = "35";
  abiVersion = "x86";
  systemImageType = "default";
}
```
Based on what you posted, it sounds like that should not work because it satisfies condition A, but not condition B. Specifically, it satisfies condition A because `x86` code can run on `x86_64-linux` systems. It does not satisfy condition B because there `"x86"` isn’t listed as a valid option by `cat pkgs/development/mobile/androidenv/repo.json | jq '.images."35".default | keys'`. Am I understanding correctly?
