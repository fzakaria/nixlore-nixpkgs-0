From: "panicrune" <panicrune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluffychat: 2.6.0 -> 2.7.2
Date: Tue, 23 Jun 2026 11:10:43 +0000
Message-ID: <534196.rc3459230738@nixpkgs.nixlore.dev>
In-Reply-To: <534196.patch.94653960ade4@nixpkgs.nixlore.dev>
References: <534196@nixpkgs.nixlore.dev> <534196.patch.94653960ade4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534196#discussion_r3459230738
X-GitHub-Login: panicrune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluffychat/package.nix b/pkgs/by-name/fl/fluffychat/package.nix
> @@ -106,7 +108,7 @@ flutter341.buildFlutterApplication (
>  
>            postPatch = ''
>              substituteInPlace third_party/CMakeLists.txt \

The following change causes build failure and shows a useful error when there is a version mismatch.

```suggestion
            # Since we directly supply the binray distribution of libwebrtc instead of letting the builder download it we need to check that we still provide the correct version.
            # nixpkgs forbids import from derivation, so we cannot simply read the contents to fetch the correct version
            if ! grep -q "binary_version = libwebrtc.${libwebrtc_version}" third_party/libwebrtc_version.ini; then
              echo -en "\nWrong libwebrtc version is in use!\n\t'libwebrtc.${libwebrtc_version}' was supplied, but cannot be found in 'third_party/libwebrtc_version.ini'.\nflutter_webrtc expects the following version:\n\t"
              grep "binary_version" third_party/libwebrtc_version.ini; echo
              false # triggers the build failure
            fi
            substituteInPlace third_party/CMakeLists.txt \
```

output as shown at the end of nix-build -A fluffychat on version mismatch
```
error: builder for '/nix/store/229aizf2yzinvlg3a7sfabj2my9ypr96-flutter_webrtc-1.5.1.drv' failed with exit code 1;
       last 10 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/h8l1ikixzyr0v4zd5xc56xaf2sf06jvx-pub-flutter_webrtc-1.5.1
       > source root is pub-flutter_webrtc-1.5.1
       > Running phase: patchPhase
       >
       > Wrong libwebrtc version is in use!
       >       'libwebrtc.m144.7559.02' was supplied, but cannot be found in 'third_party/libwebrtc_version.ini'.
       > flutter_webrtc expects the following version:
       >      binary_version = libwebrtc.m144.7559.09
       >
```
