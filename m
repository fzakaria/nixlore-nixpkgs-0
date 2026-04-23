From: "0fflineuser" <0fflineuser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter335: `flutter create ...` crashes with an error
Date: Thu, 23 Apr 2026 15:32:34 +0000
Message-ID: <507700.c4305720107@nixpkgs.nixlore.dev>
In-Reply-To: <507700@nixpkgs.nixlore.dev>
References: <507700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507700#issuecomment-4305720107
X-GitHub-Login: 0fflineuser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, 
I get the same error as @kolchurinvv when using flutter from unstable.
Using stable works.
I use a nix shell like in the documentation here: https://nixos.wiki/wiki/Flutter#Packaging
```
{
  description = "Flutter";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/25.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs =
    {
      self,
      nixpkgs,
      nixpkgs-unstable,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs {
          inherit system;
          config = {
            android_sdk.accept_license = true;
            allowUnfree = true;
          };
        };
        pkgs-unstable = import nixpkgs-unstable {
          inherit system;
          config = {
            android_sdk.accept_license = true;
            allowUnfree = true;
          };
        };
        androidSdk = pkgs.androidenv.androidPkgs.androidsdk;
      in
      {
        devShell = pkgs.mkShell {
          ANDROID_SDK_ROOT = "${androidSdk}/libexec/android-sdk";
          ANDROID_HOME = "${androidSdk}/libexec/android-sdk";
          buildInputs = [
            androidSdk
            pkgs.jdk17
            # This works:
            pkgs.flutter
            # This doesn't:
            #pkgs-unstable.flutter
          ];
        };
      }
    );
}

```
