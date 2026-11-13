From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFlutterApplication: add darwin support
Date: Fri, 13 Nov 2026 13:25:56 +0000
Message-ID: <584551.rc4563818800@nixpkgs.nixlore.dev>
In-Reply-To: <584551.patch.428ee93fd5c7@nixpkgs.nixlore.dev>
References: <584551@nixpkgs.nixlore.dev> <584551.patch.428ee93fd5c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584551#discussion_r4563818800
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dart.section.md b/doc/languages-frameworks/dart.section.md

This reads very staccato, like disconnected bullet points. If you can, it would be preferable to tell a bit more of a story. In particular, give a bit more context about why/when these facts are important, and present them in logical order. E.g., instead of

> macOS builds require the full Apple Xcode toolchain.
> The builder uses `darwin.xcode_27` by default.
> Download Xcode from Apple and import it into the Nix store using the instructions printed by the Xcode package.
> Xcode is unfree; enable unfree packages in your Nixpkgs configuration.
> Override the builder's `xcode` argument to select another Xcode version.
> Nixpkgs' `xcbuild` does not implement the commands Flutter uses, including Swift package resolution.

Try:

> To build macOS applications, the full Apple Xcode toolchain is required.
> Because Xcode is unfree, enable unfree packages in your Nixpkgs configuration [or set `NIXPKGS_ALLOW_UNFREE` on the CLI?] and download it manually.
> Running the `darwin.xcode` package prints an up-to-date download link along with specific instructions to add the package to the Nix Store.
>
> The builder uses `darwin.xcode_27` by default, but a specific version can be set by overriding the builder's `xcode` argument.
>
> Nixpkgs' `xcbuild` does not implement the commands Flutter uses, including Swift package resolution.
> ...
