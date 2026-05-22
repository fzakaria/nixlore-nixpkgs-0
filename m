From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] various: drop/switch gtk2 packages to forks, part 1
Date: Fri, 22 May 2026 00:12:14 +0000
Message-ID: <522843.c4513811184@nixpkgs.nixlore.dev>
In-Reply-To: <522843@nixpkgs.nixlore.dev>
References: <522843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522843#issuecomment-4513811184
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtdialog have gtk3 fork https://github.com/01micko/gtk3dialog (runtime failure without patches, 1 star upstream, dont think it worth it)
asunder too https://github.com/rizalmart/asunder-gtk3 (migrated)
gftp can be converted to gtk3 build https://github.com/masneyb/gftp (easy fix, added)
hasmail have been rewritten in rust https://github.com/jonhoo/buzz/ (out of scope of this pr)

wip patch for gtkdialog for reference
```diff
  diff --git a/pkgs/by-name/gt/gtdialog/no-input-help.patch b/pkgs/by-name/gt/gtdialog/no-input-help.patch
  new file mode 100644
  index 000000000000..7a7df0f2e000
  --- /dev/null
  +++ b/pkgs/by-name/gt/gtdialog/no-input-help.patch
  @@ -0,0 +1,20 @@
  +diff --git a/src/gtk3dialog.c b/src/gtk3dialog.c
  +index c191067..897423c 100644
  +--- a/src/gtk3dialog.c
  ++++ b/src/gtk3dialog.c
  +@@ -304,0 +305,12 @@ gtk3dialog_init(
  ++
  ++    if (!option_version &&
  ++                    option_input_variable == NULL &&
  ++                    option_input_file == NULL &&
  ++                    option_event_file == NULL &&
  ++                    !option_input_stdin) {
  ++            gchar *help_text = g_option_context_get_help(context, TRUE, NULL);
  ++            g_print("%s", help_text);
  ++            g_free(help_text);
  ++            g_option_context_free(context);
  ++            exit(EXIT_SUCCESS);
  ++    }
  diff --git a/pkgs/by-name/gt/gtdialog/package.nix b/pkgs/by-name/gt/gtdialog/package.nix
  index bcfe50d7324b..e5cc8b8726c1 100644
  --- a/pkgs/by-name/gt/gtdialog/package.nix
  +++ b/pkgs/by-name/gt/gtdialog/package.nix
  @@ -1,46 +1,43 @@
   {
     lib,
     stdenv,
  -  cdk,
  -  unzip,
  -  gtk2,
  -  glib,
  -  ncurses,
  -  pkg-config,
     fetchFromGitHub,
  +  bison,
  +  flex,
  +  gtk3,
  +  meson,
  +  ninja,
  +  pkg-config,
   }:

   stdenv.mkDerivation (finalAttrs: {
  -  pname = "gtdialog";
  -  version = "1.6";
  +  pname = "gtk3dialog";
  +  version = "0.1.2";

     src = fetchFromGitHub {
  -    owner = "orbitalquark";
  -    repo = "gtdialog";
  -    rev = "gtdialog_${finalAttrs.version}";
  -    hash = "sha256-TdYwT4bC+crTSNGJIr1Nno+/h1YgxNp0BR5MQtxdrVg=";
  +    owner = "01micko";
  +    repo = "gtk3dialog";
  +    rev = "e1577ad274bcba25aee984d8b4e16b8a4c42e5f8";
  +    hash = "sha256-ByD555bLBuCXMYTd1gmbKaoMb3I6BS3wS6NCMvWp0vE=";
     };

  +  patches = [ ./no-input-help.patch ];
  +
     nativeBuildInputs = [
  +    bison
  +    flex
  +    meson
  +    ninja
       pkg-config
  -    unzip
     ];
  -  buildInputs = [
  -    cdk
  -    gtk2
  -    glib
  -    ncurses
  -  ];
  -
  -  makeFlags = [ "PREFIX=$(out)" ];
  +  buildInputs = [ gtk3 ];

     meta = {
       description = "Cross-platform helper for creating interactive dialogs";
  -    mainProgram = "gtdialog";
  -    license = lib.licenses.mit;
  +    mainProgram = "gtk3dialog";
  +    license = lib.licenses.gpl2Only;
       maintainers = with lib.maintainers; [ raskin ];
       platforms = lib.platforms.linux;
  -    homepage = "http://foicica.com/gtdialog";
  -    downloadPage = "http://foicica.com/gtdialog/download";
  +    homepage = "https://github.com/01micko/gtk3dialog";
     };
   })
  ```
