From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] mozc: use the standalone UT dictionary merger
Date: Tue, 06 Oct 2026 05:08:47 +0000
Message-ID: <570751.patch.c51b5bac3ac8@nixpkgs.nixlore.dev>
In-Reply-To: <570751@nixpkgs.nixlore.dev>
References: <570751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570751/commits/c51b5bac3ac8c1b4af4ed082ce3b4b4ebab96313
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update merge-ut-dictionaries to export the patched upstream Python executable
and invoke it during the Mozc build with pinned local inputs. Keep the
executable interface change and its caller update atomic.

Support both legacy archives and current txt.bz2 inputs while the dictionary
packages are updated individually.

Assisted-by: pi (OpenAI gpt-6.1-sol)
---
 .../merge-dictionaries-local-inputs.patch     | 107 ++++++++++++++++++
 .../me/merge-ut-dictionaries/package.nix      |  65 +++--------
 pkgs/by-name/mo/mozc/package.nix              |  36 ++++--
 3 files changed, 149 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/by-name/me/merge-ut-dictionaries/merge-dictionaries-local-inputs.patch

diff --git a/pkgs/by-name/me/merge-ut-dictionaries/merge-dictionaries-local-inputs.patch b/pkgs/by-name/me/merge-ut-dictionaries/merge-dictionaries-local-inputs.patch
new file mode 100644
index 000000000000..2ff7adea7317
--- /dev/null
+++ b/pkgs/by-name/me/merge-ut-dictionaries/merge-dictionaries-local-inputs.patch
@@ -0,0 +1,107 @@
+Read local inputs from MOZC_SOURCE and JAWIKI_TITLES instead of downloading
+them. Preserve upstream's processing and indentation.
+
+--- a/src/merge/merge_dictionaries.py
++++ b/src/merge/merge_dictionaries.py
+@@ -9,6 +9,7 @@
+ import html
+ import io
+ import json
++import os
+ import re
+ import sys
+ import urllib.request
+@@ -64,27 +65,9 @@
+ 
+ 
+ def get_mozc_entry():
+-    # Mozc の最終コミット日を取得
+-    url = 'https://api.github.com/repos/google/mozc/commits/master'
+-
+-    with urllib.request.urlopen(url) as response:
+-        data = json.loads(response.read().decode())
+-        date_str = data['commit']['committer']['date']
+-
+-    date_str = datetime.fromisoformat(date_str)
+-    date_str = date_str.strftime('%Y%m%d')
+-
+-    # Mozc のアーカイブを取得
+-    url = 'https://github.com/google/mozc/archive/refs/heads/master.zip'
+-
+-    if not Path(f'mozc-{date_str}.zip').exists():
+-        urllib.request.urlretrieve(
+-                url, f'mozc-{date_str}.zip')
+-
+-    with ZipFile(f'mozc-{date_str}.zip') as zip_ref:
++    if True: # Redundant if to match original indentation
+         # 一般名詞の ID を取得
+-        with zip_ref.open(
+-                'mozc-master/src/data/dictionary_oss/id.def') as file:
++        with open(os.environ['MOZC_SOURCE'] + '/src/data/dictionary_oss/id.def', 'rb') as file:
+             for line in file:
+                 line = line.decode()
+ 
+@@ -93,15 +76,14 @@
+                     break
+ 
+         # Mozc 辞書のファイルリストを取得
+-        all_files = zip_ref.namelist()
+-        dict_path = 'mozc-master/src/data/dictionary_oss/dictionary0'
+-        dict_files = [f for f in all_files if f.startswith(dict_path)]
++        dict_path = Path(os.environ['MOZC_SOURCE']) / 'src/data/dictionary_oss'
++        dict_files = sorted(dict_path.glob('dictionary0*'))
+ 
+         # Mozc 辞書のエントリを取得
+         mozc_entry = []
+ 
+         for dict_file in dict_files:
+-            with zip_ref.open(dict_file) as file:
++            with open(dict_file, 'rb') as file:
+                 # バイナリストリームをテキストストリームに変換
+                 file_text = io.TextIOWrapper(file, encoding='utf-8')
+                 reader = csv.reader(file_text, delimiter='\t')
+@@ -148,43 +130,9 @@
+ 
+ 
+ def generate_jawiki_hit_dict():
+-    # jawiki-*-multistream-index.txt.bz2 を取得
+-    url = 'https://dumps.wikimedia.org/jawiki/latest/' + \
+-        'jawiki-latest-pages-articles-multistream-index.txt.bz2-rss.xml'
+-
+-    headers = {
+-        "User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) \
+-        Chrome/91.0.4472.124"}
+-
+-    try:
+-        req = urllib.request.Request(url, headers=headers)
+-        with urllib.request.urlopen(req) as response:
+-            root = ET.fromstring(response.read().decode())
+-    except urllib.error.HTTPError as e:
+-        print(f'Error: {e.code}')
+-
+-    description_text = root.find('.//item/description').text
+-    url = re.search(r'href="([^"]+)"', description_text).group(1)
+-
+-    jawiki_index_file = url.rsplit('/', 1)[1]
+-
+-    if not Path(jawiki_index_file).exists():
+-        try:
+-            req = urllib.request.Request(url, headers=headers)
+-            with urllib.request.urlopen(req) as response, \
+-                    open(jawiki_index_file, "wb") as out_file:
+-                # 1MB ずつ書き込む
+-                while True:
+-                    chunk = response.read(1024 * 1024)
+-                    if not chunk:
+-                        break
+-                    out_file.write(chunk)
+-        except urllib.error.HTTPError as e:
+-            print(f'Error: {e.code}')
+-
+     jawiki_index = []
+ 
+-    with bz2.open(jawiki_index_file, 'rt', encoding='utf-8') as file:
++    with open(os.environ['JAWIKI_TITLES'], 'rt', encoding='utf-8') as file:
+         entry_to_skip = (
+             'ファイル:', 'Wikipedia:', 'Template:', 'Portal:',
+             'Help:', 'Category:', 'プロジェクト:', '曖昧さ回避')
diff --git a/pkgs/by-name/me/merge-ut-dictionaries/package.nix b/pkgs/by-name/me/merge-ut-dictionaries/package.nix
index 571786f264fd..18faf36ac2d9 100644
--- a/pkgs/by-name/me/merge-ut-dictionaries/package.nix
+++ b/pkgs/by-name/me/merge-ut-dictionaries/package.nix
@@ -4,69 +4,32 @@
   stdenvNoCC,
   nix-update-script,
   python3,
-  jawiki-all-titles-in-ns0,
-  ibus-engines,
-
-  mozcdic-ut-jawiki,
-  mozcdic-ut-personal-names,
-  mozcdic-ut-place-names,
-  mozcdic-ut-sudachidict,
-
-  dictionaries ? [
-    mozcdic-ut-jawiki
-    mozcdic-ut-personal-names
-    mozcdic-ut-place-names
-    mozcdic-ut-sudachidict
-  ],
 }:
 
-assert lib.assertMsg (dictionaries != [ ]) "merge-ut-dictionaries needs at least one dictionary.";
-
 stdenvNoCC.mkDerivation {
   pname = "merge-ut-dictionaries";
-  version = "0-unstable-2024-10-13";
+  version = "0-unstable-2026-10-03";
 
   src = fetchFromGitHub {
     owner = "utuhiro78";
     repo = "merge-ut-dictionaries";
-    rev = "4e08ad0bc0e493a35e9408edf963a3e77257b4cf";
-    hash = "sha256-o+4a2FdMfKnCrZ7b+gbVwCBxs72M0QY4C8EnNyBZqXU=";
+    rev = "6239884099ddc0c4d5bb1453b20441121d20593e";
+    hash = "sha256-w8cOhDho/ayFb0bG2cRCeFZknRi6YSI7qm2+n6mnPB0=";
   };
 
-  nativeBuildInputs = [ python3 ];
-
-  preConfigure = ''
-    cd src
-
-    substituteInPlace make.sh \
-      --replace-fail "git" "true #" \
-      --replace-fail "mv mozcdic-ut" "#"
-
-    substituteInPlace count_word_hits.py \
-      --replace-fail 'subprocess.run' "#" \
-      --replace-fail "jawiki-latest-all-titles-in-ns0.gz" "${jawiki-all-titles-in-ns0}/jawiki-all-titles-in-ns0.gz"
+  patches = [
+    # Use Nix-provided local inputs instead of downloading mutable data.
+    # Not upstreamed: this patch implements Nixpkgs' offline build workflow.
+    ./merge-dictionaries-local-inputs.patch
+  ];
 
-    substituteInPlace remove_duplicate_ut_entries.py \
-      --replace-fail "url =" 'url = "${ibus-engines.mozc.src}/src/data/dictionary_oss/id.def"#' \
-      --replace-fail "urllib.request.urlopen" "open" \
-      --replace-fail "read().decode()" "read()"
+  buildInputs = [ python3 ];
 
-    for dir in ${lib.concatStringsSep " " dictionaries}; do
-      cp -v $dir/mozcdic-ut-*.txt.tar.bz2 .
-    done
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    bash make.sh
-
-    runHook postBuild
-  '';
+  dontBuild = true;
 
   installPhase = ''
     runHook preInstall
-    install -Dt $out mozcdic-ut.txt
+    install -Dm755 src/merge/merge_dictionaries.py "$out/bin/merge-ut-dictionaries"
     runHook postInstall
   '';
 
@@ -78,13 +41,11 @@ stdenvNoCC.mkDerivation {
   };
 
   meta = {
-    description = "Mozc UT dictionaries are additional dictionaries for Mozc";
+    description = "Merge additional UT dictionaries for Mozc";
+    mainProgram = "merge-ut-dictionaries";
     homepage = "https://github.com/utuhiro78/merge-ut-dictionaries";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ pineapplehunter ];
     platforms = lib.platforms.all;
-    # this does not need to be separately built
-    # it only provides a dictionary
-    hydraPlatforms = [ ];
   };
 }
diff --git a/pkgs/by-name/mo/mozc/package.nix b/pkgs/by-name/mo/mozc/package.nix
index be09f12db089..79beca793989 100644
--- a/pkgs/by-name/mo/mozc/package.nix
+++ b/pkgs/by-name/mo/mozc/package.nix
@@ -11,15 +11,14 @@
   libglvnd,
   stdenv,
   writableTmpDirAsHomeHook,
+  merge-ut-dictionaries,
+  jawiki-all-titles-in-ns0,
 
   dictionaries ? [ ],
-  merge-ut-dictionaries,
 }:
 let
   bazel = bazel_9;
 
-  ut-dictionary = merge-ut-dictionaries.override { inherit dictionaries; };
-
   pname = "mozc-server";
   version = "3.35.6354";
 
@@ -37,6 +36,7 @@ let
     python3
     qt6.wrapQtAppsHook
     writableTmpDirAsHomeHook
+    merge-ut-dictionaries
   ];
 
   buildInputs = [
@@ -211,14 +211,36 @@ stdenv.mkDerivation {
     substituteInPlace config.bzl \
       --replace-fail "/usr/bin/xdg-open" "${xdg-utils}/bin/xdg-open" \
       --replace-fail "/usr" "$out"
-  ''
-  + lib.optionalString (dictionaries != [ ]) ''
-    cat ${ut-dictionary}/mozcdic-ut.txt >> data/dictionary_oss/dictionary00.txt
   '';
 
   buildPhase = ''
     runHook preBuild
-
+  ''
+  + lib.optionalString (dictionaries != [ ]) ''
+    # Accept both archive formats while the dictionaries are updated separately.
+    dictionaryInputs=()
+    for dictionary in ${lib.concatMapStringsSep " " (dictionary: "${dictionary}/mozcdic-ut-*.txt*.bz2") dictionaries}; do
+      case "$dictionary" in
+        *.tar.bz2)
+          dictionaryDir=$(mktemp -d)
+          tar -xjf "$dictionary" -C "$dictionaryDir"
+          bzip2 "$dictionaryDir"/*.txt
+          dictionaryInputs+=( "$dictionaryDir"/*.txt.bz2 )
+          ;;
+        *) dictionaryInputs+=( "$dictionary" ) ;;
+      esac
+    done
+
+    bzcat "''${dictionaryInputs[@]}" > mozcdic-ut.txt
+    # Present the title dump in upstream's offset:page_id:title format.
+    gzip -dc ${jawiki-all-titles-in-ns0}/jawiki-all-titles-in-ns0.gz \
+      | sed '1d; s/_/ /g; s/^/0:0:/' > jawiki-all-titles-in-ns0
+
+    MOZC_SOURCE=${src} JAWIKI_TITLES="$PWD/jawiki-all-titles-in-ns0" \
+      merge-ut-dictionaries mozcdic-ut.txt
+    cat mozcdic-ut.txt >> data/dictionary_oss/dictionary00.txt
+  ''
+  + ''
     # --action_env=HOME forwards the hook's HOME into Bazel actions with sandbox=false and auto-allocate-uids=true.
     bazel build \
       --action_env=HOME \
