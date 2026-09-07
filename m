From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity_4: init at 4.0.0
Date: Mon, 07 Sep 2026 15:12:41 +0000
Message-ID: <559623.c5572629542@nixpkgs.nixlore.dev>
In-Reply-To: <559623@nixpkgs.nixlore.dev>
References: <559623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559623#issuecomment-5572629542
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank, native testing on the M2 MacBook confirms that retained Qt bundling can complete the build. The experiment sets the existing Nix Qt override `NIX_QMLIMPORTSCANNER`, supplies only existing QML import directories, and passes `-no-strip` to `macdeployqt`. Nix still performs its normal stripping phase.

The first bundled artifact then failed at runtime: the automatic Qt hook wrapped copied framework libraries as executables. `dyld` rejected QtCore5Compat with “cannot link against a main executable”. For retained bundling, your targeted `wrapQtApp` approach is necessary here: disable automatic bundle scanning and wrap only Audacity’s executable. The corrected experiment built successfully on the M2 and passed `--long-version` and `--plugin-registration-self-test`. The self-test found the bundled Nyquist runtime resources. These checks do not establish successful GUI plugin scanning or Spotlight discovery. My earlier statement that an explicit call was unnecessary applied to the store-backed variant, not a bundle containing executable-bit framework libraries.

The bundling changes are now promoted in commit `8a1c09e9bac7`; see https://github.com/NixOS/nixpkgs/pull/559623#issuecomment-5573316264.
