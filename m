From: "mactep" <mactep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-pomodoro: 0.28.1 -> 1.1.1
Date: Tue, 07 Jul 2026 19:20:11 +0000
Message-ID: <521258.c4907715427@nixpkgs.nixlore.dev>
In-Reply-To: <521258@nixpkgs.nixlore.dev>
References: <521258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521258#issuecomment-4907715427
X-GitHub-Login: mactep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that with this update, the GNOME extension [is no longer installed alongside the app](https://github.com/focustimerhq/FocusTimer/issues/767#issuecomment-4297572725), which may cause confusion. I guess we could add a warning about it since the application will prompt the user to install the extension, but this feature [is gated behind the `IS_PUBLISHED` flag](https://github.com/focustimerhq/FocusTimer/blob/71e02968e0c3a9373680a7c46bcf9278978f7c70/src/plugins/gnome/shell-extension.vala#L24) because the extension [is still not available](https://github.com/focustimerhq/gnome-shell-extension-focus-timer#from-extensionsgnomeorg) on https://extensions.gnome.org.

For documentation purposes, this is the derivation I'm using for the extension:
<pre>`{
  lib,
  stdenv,
  fetchFromGitHub,
  meson,
  ninja,
  pkg-config,
  glib,
  focustimer,
}:

let
  extensionUuid = "focus-timer@focustimerhq.github.io";
in
stdenv.mkDerivation rec {
  pname = "gnome-shell-extension-focustimer";
  version = "2";

  src = fetchFromGitHub {
    owner = "focustimerhq";
    repo = "gnome-shell-extension-focus-timer";
    tag = version;
    hash = "sha256-/L0fO56ivNDT+5dua0S9QcdcjnjukPuky5LZfkYjGSk=";
  };

  nativeBuildInputs = [
    meson
    ninja
    pkg-config
    glib
  ];

  propagatedBuildInputs = [ focustimer ];

  mesonFlags = [ "-Dbundle=true" ];

  postInstall = ''
    glib-compile-schemas --strict \
      "$out/share/gnome-shell/extensions/${extensionUuid}/schemas"
  '';

  passthru = {
    extensionUuid = extensionUuid;
    extensionPortalSlug = "focustimer";
  };

  meta = {
    description = "GNOME Shell integration for the Focus Timer app";
    longDescription = ''
      Top-bar indicator, notifications, break overlay, do-not-disturb toggle
      and lock-screen widget for Focus Timer, a pomodoro-style time
      management utility.
    '';
    homepage = "https://github.com/focustimerhq/gnome-shell-extension-focus-timer";
    license = lib.licenses.gpl3Plus;
    platforms = lib.platforms.linux;
  };
}`</pre>
