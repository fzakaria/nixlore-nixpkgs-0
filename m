From: "RohanHart" <RohanHart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-studio: fails to validate SDK
Date: Mon, 16 Nov 2026 21:47:09 +0000
Message-ID: <558397.c6930370848@nixpkgs.nixlore.dev>
In-Reply-To: <558397@nixpkgs.nixlore.dev>
References: <558397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558397#issuecomment-6930370848
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a long time since I tried to use the "full" package because I need to use specific SDK versions. So instead I use this to pull in those and other components:
```nix
android-studio.withSdk (pkgs.androidenv.composeAndroidPackages {
  platformVersions = [
    "25"
    "35"
    "36"
  ];
  systemImageTypes = [ "google_apis_playstore" ];
  abiVersions = [
    "x86"
    "x86_64"
  ];
  buildToolsVersions = [ "35.0.0" ];
  includeNDK = true;
  ndkVersion = "28.2.13676358";
  includeEmulator = true;
  includeSystemImages = true;
  includeSources = true;
  useGoogleAPIs = true;
  includeExtras = [
    "extras;google;google_play_services"
    "extras;google;m2repository"
  ];
}).androidsdk)
```
While this does install into the read-only `/nix/store` it is perfectly usable.
