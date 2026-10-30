From: "shaaanuu" <shaaanuu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-studio: fails to validate SDK
Date: Fri, 30 Oct 2026 17:09:51 +0000
Message-ID: <558397.c6528704619@nixpkgs.nixlore.dev>
In-Reply-To: <558397@nixpkgs.nixlore.dev>
References: <558397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558397#issuecomment-6528704619
X-GitHub-Login: shaaanuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the unstable too. Same. And i think i found it..

I used `.withSdk` to attach the Nix-managed SDK:

```
androidStudio = pkgs.android-studio.withSdk android.androidsdk;
```

This made Android Studio use an SDK inside /nix/store, which is read-only. And it showed the error (I think it's trying to download for the latest android platform version 37 into that read-only folder. I only added the platform 33 since my phone is 33. Didn't tested for 37.)

removing `.withSdk` and switched to plain Android Studio:

```
androidStudio = pkgs.android-studio;
```

then pointing it to a writable SDK directory:

```
ANDROID_HOME="$HOME/Android/Sdk"
ANDROID_SDK_ROOT="$HOME/Android/Sdk"
```

fixed it.

This also downloads the platform 37 by default... I think putting this into it would have solved it (not sure).
