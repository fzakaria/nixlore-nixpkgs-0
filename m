From: "kolchurinvv" <kolchurinvv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PANIC: Cannot find AVD system path. Please define ANDROID_SDK_ROOT
Date: Wed, 17 Dec 2025 20:03:29 +0000
Message-ID: <428766.c3666957421@nixpkgs.nixlore.dev>
In-Reply-To: <428766@nixpkgs.nixlore.dev>
References: <428766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428766#issuecomment-3666957421
X-GitHub-Login: kolchurinvv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same issue here. i know if you modify the `~/.android/avd/[your-avd-name].avd/config.ini` to reflect the file structure in `/nix/store/...`
then the emulator will launch,
```
image.sysdir.1=system-images/android-36/google_apis_playstore/x86_64/
```
change the above to 
```
image.sysdir.1=system-images/android-36.1/google_apis_playstore/x86_64/
```
☝️ notice the .1

 but in my case `flutter run` still fails, because gradle wants 36.2 revision installed, and tries to install it - which obviously fails
