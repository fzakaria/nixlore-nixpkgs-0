From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgnomeplatform: CMake4 fix
Date: Tue, 07 Oct 2025 19:11:54 +0000
Message-ID: <449396.rc2411633518@nixpkgs.nixlore.dev>
In-Reply-To: <449396.patch.31debee9eace@nixpkgs.nixlore.dev>
References: <449396@nixpkgs.nixlore.dev> <449396.patch.31debee9eace@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449396#discussion_r2411633518
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qgnomeplatform/default.nix b/pkgs/development/libraries/qgnomeplatform/default.nix
> @@ -62,6 +62,8 @@ stdenv.mkDerivation rec {
>    cmakeFlags = [
>      "-DGLIB_SCHEMAS_DIR=${glib.getSchemaPath gsettings-desktop-schemas}"
>      "-DQT_PLUGINS_DIR=${placeholder "out"}/${qtbase.qtPluginPrefix}"
> +    # Fix the build with CMake 4.
> +    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"

From the tracking issue description:
> *Versions between 3.5<=version<3.10 are deprecated and will lose support in a bit. The goal is to bump cmake compat version to at least 3.10+ so we won't have the same issues in half a year again.*
