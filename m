From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sfizz-ui: new package, to reflect the upstream split of sfizz
Date: Sat, 13 Dec 2025 10:41:50 +0000
Message-ID: <457744.rc2616227262@nixpkgs.nixlore.dev>
In-Reply-To: <457744.patch.fb4873ffb8db@nixpkgs.nixlore.dev>
References: <457744@nixpkgs.nixlore.dev> <457744.patch.fb4873ffb8db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457744#discussion_r2616227262
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sf/sfizz-ui/package.nix b/pkgs/by-name/sf/sfizz-ui/package.nix

```suggestion
      --replace-fail \
        'auto glibPath = g_find_program_in_path("zenity");' \
        'auto glibPath = g_strdup("${lib.getExe zenity}");'

    substituteInPlace plugins/editor/external/vstgui4/vstgui/lib/platform/linux/x11fileselector.cpp \
      --replace-fail \
        'zenitypath = "zenity"' \
        'zenitypath = "${lib.getExe zenity}"'
```
