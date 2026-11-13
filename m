From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFlutterApplication: add darwin support
Date: Fri, 13 Nov 2026 16:40:34 +0000
Message-ID: <584551.rc4566020613@nixpkgs.nixlore.dev>
In-Reply-To: <584551.rc4563818800@nixpkgs.nixlore.dev>
References: <584551@nixpkgs.nixlore.dev> <584551.rc4563818800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584551#discussion_r4566020613
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dart.section.md b/doc/languages-frameworks/dart.section.md

Thanks for the review mate! Let me know what you think of them now :)

Also one other thing, I don't know if you prefer the version I just changed it to or something like this instead so let me know:

> Before building, make the full Apple Xcode toolchain available in the Nix store.
Flutter needs this toolchain because Nixpkgs' `xcbuild` does not implement all the commands it uses, including Swift package resolution.
The Nixpkgs Xcode package requires a manually downloaded copy of Xcode, so first [enable unfree packages](#sec-allow-unfree) in your Nixpkgs configuration, then attempt to build `darwin.xcode_27`.
If Xcode is missing from the store, that build prints Apple's download link and instructions for importing the downloaded copy.
After importing it, retry the application build.
>
>The builder uses `darwin.xcode_27` by default.
If your project needs another Xcode version, override the builder's `xcode` argument and import that version instead.
