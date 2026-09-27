From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jiten: drop
Date: Sun, 27 Sep 2026 05:39:47 +0000
Message-ID: <567342.patch.c9113134e581@nixpkgs.nixlore.dev>
In-Reply-To: <567342@nixpkgs.nixlore.dev>
References: <567342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567342/commits/c9113134e581dd8a1118c0c067bc8065cdc62334
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jiten/cookie-fix.patch |  39 --------
 pkgs/by-name/ji/jiten/package.nix      | 129 -------------------------
 pkgs/top-level/aliases.nix             |   1 +
 3 files changed, 1 insertion(+), 168 deletions(-)
 delete mode 100644 pkgs/by-name/ji/jiten/cookie-fix.patch
 delete mode 100644 pkgs/by-name/ji/jiten/package.nix

diff --git a/pkgs/by-name/ji/jiten/cookie-fix.patch b/pkgs/by-name/ji/jiten/cookie-fix.patch
deleted file mode 100644
index 0a67c8a4e5e9..000000000000
--- a/pkgs/by-name/ji/jiten/cookie-fix.patch
+++ /dev/null
@@ -1,39 +0,0 @@
-diff --git a/jiten/app.py b/jiten/app.py
-index 6d54020..f30a1d8 100644
---- a/jiten/app.py
-+++ b/jiten/app.py
-@@ -149,13 +149,22 @@ True
- >>> d.index("JLPT N3") < d.index("歯", d.index("JLPT N5")) < d.index("JLPT N2")
- True
- 
-->>> sorted( (c.name, c.value) for c in client.cookie_jar )
-+>>> def cookies():
-+...   import importlib.metadata
-+...   v = tuple(map(int, importlib.metadata.version("werkzeug").split(".")))
-+...   if v < (2, 3):
-+...     return sorted( (c.name, c.value) for c in client.cookie_jar )
-+...   else:
-+...     cookies = [ client.get_cookie(k) for k in PREFS ]
-+...     return sorted( (c.key, c.value) for c in cookies if c is not None )
-+
-+>>> cookies()
- []
- >>> p = dict(dark = "yes", lang = "eng ger oops".split())
- >>> r = client.post("/_save_prefs", data = p, follow_redirects = True)
- >>> r.status
- '200 OK'
-->>> sorted( (c.name, c.value) for c in client.cookie_jar )
-+>>> cookies()
- [('dark', 'yes'), ('lang', '"eng ger"'), ('large', 'no'), ('max', '50'), ('nogrid', 'no'), ('nor2h', 'no'), ('roma', 'no')]
- 
- """                                                             # }}}1
-@@ -168,8 +177,7 @@ import kanjidraw
- import click, flask, jinja2, werkzeug
- 
- os.environ["FLASK_SKIP_DOTENV"] = "yes"                       #  FIXME
--from flask import Flask, abort, escape, make_response, redirect, \
--                  request, render_template, url_for
-+from flask import Flask, abort, make_response, redirect, request, render_template, url_for
- 
- from .version import __version__, py_version
- from .kana import kana2romaji
diff --git a/pkgs/by-name/ji/jiten/package.nix b/pkgs/by-name/ji/jiten/package.nix
deleted file mode 100644
index e716444fabd7..000000000000
--- a/pkgs/by-name/ji/jiten/package.nix
+++ /dev/null
@@ -1,129 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3,
-  bash,
-  makeWrapper,
-  kanjidraw,
-  installShellFiles,
-  pcre,
-  sqlite,
-  nodejs,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "jiten";
-  version = "1.1.0";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "obfusk";
-    repo = "jiten";
-    rev = "v${version}";
-    sha256 = "13bdx136sirbhxdhvpq5kf0r6q1xvm5zyzp454z51gy0v6rn0qrp";
-  };
-
-  nonFreeData = fetchFromGitHub {
-    owner = "obfusk";
-    repo = "jiten-nonfree-data";
-    rev = "v${version}";
-    sha256 = "16sz8i0sw7ggy6kijcx4qyl2zr6xj789x4iav0yyllx12dfgp5b1";
-  };
-
-  patches = [
-    # Potentially can be dropped after the next release
-    # https://github.com/NixOS/nixpkgs/issues/271600
-    ./cookie-fix.patch
-  ];
-
-  nativeBuildInputs = [
-    makeWrapper
-    installShellFiles
-  ];
-  buildInputs = [
-    pcre
-    sqlite
-  ];
-  propagatedBuildInputs = with python3.pkgs; [
-    click
-    flask
-    kanjidraw
-  ];
-  nativeCheckInputs = [ nodejs ];
-
-  preBuild = ''
-    export JITEN_VERSION=${version}   # override `git describe`
-    export JITEN_FINAL=yes            # build & package *.sqlite3
-  '';
-
-  postPatch = ''
-    rmdir nonfree-data
-    ln -s ${nonFreeData} nonfree-data
-    substituteInPlace Makefile --replace /bin/bash ${bash}/bin/bash
-    substituteInPlace jiten/res/jmdict/Makefile \
-      --replace /bin/bash ${bash}/bin/bash
-  '';
-
-  checkPhase = ''
-    make test
-  '';
-
-  postInstall = ''
-    # requires pywebview
-    rm $out/bin/jiten-gui
-
-    installShellCompletion --cmd jiten \
-      --bash <(_JITEN_COMPLETE=bash_source $out/bin/jiten) \
-      --zsh <(_JITEN_COMPLETE=zsh_source $out/bin/jiten) \
-      --fish <(env _JITEN_COMPLETE=fish_source $out/bin/jiten)
-  '';
-
-  meta = {
-    description = "Japanese android/cli/web dictionary based on jmdict/kanjidic";
-    longDescription = ''
-      Jiten is a Japanese dictionary based on JMDict/Kanjidic
-
-      Fine-grained search using regexes (regular expressions)
-      • simple searches don't require knowledge of regexes
-      • quick reference available in the web interface and android app
-
-      JMDict multilingual japanese dictionary
-      • kanji, readings (romaji optional), meanings & more
-      • meanings in english, dutch, german, french and/or spanish
-      • pitch accent (from Wadoku)
-      • browse by frequency/jlpt
-
-      Kanji dictionary
-      • readings (romaji optional), meanings (english), jmdict entries, radicals & more
-      • search using SKIP codes
-      • search by radical
-      • handwritten kanji recognition
-      • browse by frequency/level/jlpt/SKIP
-
-      Example sentences (from Tatoeba)
-      • with english, dutch, german, french and/or spanish translation
-      • some with audio
-
-      Stroke order
-      • input a word or sentence and see how it's written
-
-      Web interface
-      • available online at https://jiten.obfusk.dev
-      • light/dark mode
-      • search history (stored locally)
-      • tooltips to quickly see meanings and readings for kanji and words
-      • use long press for tooltips on mobile
-      • converts romaji to hiragana and between hiragana and katakana
-      • can be run on your own computer
-
-      Command-line interface
-    '';
-    homepage = "https://github.com/obfusk/jiten";
-    license = with lib.licenses; [
-      agpl3Plus # code
-      cc-by-sa-30 # jmdict/kanjidic
-      unfreeRedistributable # pitch data & audio are non-commercial
-    ];
-    maintainers = [ lib.maintainers.obfusk ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index da334bcb1dda..18e5ef774c3c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1234,6 +1234,7 @@ mapAliases {
   jhentai = throw "'jhentai' has been removed, as it is unmaintained"; # Added 2026-01-25
   jikespg = throw "'jikespg' has been removed due to lack of maintenance upstream."; # Added 2025-06-10
   jing = jing-trang; # Added 2025-09-18
+  jiten = throw "'jiten' has been removed due to reliance on pcre, and lack of upstream maintenance"; # Added 2026-09-26
   jitsi = throw "'jitsi' has been removed as it relies on gtk2 libraries"; # Added 2026-07-24
   jmtpfs = throw "'jmtpfs' has been removed, as it is unmaintained"; # Added 2026-06-06
   joplin = joplin-cli; # Added 2025-11-03
