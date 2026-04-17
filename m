From: "r3lphi" <ralphelmassih@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ankipa: init at 0-unstable-2025-12-14
Date: Fri, 17 Apr 2026 19:05:57 +0000
Message-ID: <510985.patch.7afd8fbfa8e2@nixpkgs.nixlore.dev>
In-Reply-To: <510985@nixpkgs.nixlore.dev>
References: <510985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510985/commits/7afd8fbfa8e2b3677be5d9bf33c118aa0122ab23
X-GitHub-Login: r3lphi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/an/anki/addons/ankipa/default.nix | 26 +++++++++++++++++++
 .../ankipa/remove-new-languages-check.patch   | 26 +++++++++++++++++++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/an/anki/addons/ankipa/default.nix
 create mode 100644 pkgs/by-name/an/anki/addons/ankipa/remove-new-languages-check.patch

diff --git a/pkgs/by-name/an/anki/addons/ankipa/default.nix b/pkgs/by-name/an/anki/addons/ankipa/default.nix
new file mode 100644
index 000000000000..762d4e91cfc4
--- /dev/null
+++ b/pkgs/by-name/an/anki/addons/ankipa/default.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  anki-utils,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+anki-utils.buildAnkiAddon (finalAttrs: {
+  pname = "ankipa";
+  version = "0-unstable-2025-12-14";
+  src = fetchFromGitHub {
+    owner = "warleysr";
+    repo = "ankipa";
+    rev = "ad2bc714715f98b392e642cac42af5e0b83959d3";
+    hash = "sha256-fLIqLlJtX7e3Yx1gZizjAOteaIPnlthfrCjv8qn7jy8=";
+  };
+  patches = [ ./remove-new-languages-check.patch ];
+  passthru.updateScript = nix-update-script { };
+  meta = {
+    description = ''
+      Lets you record your own pronounciation of a word or phrase and get it rated by Azure Pronounciation Assessment.
+    '';
+    homepage = "https://github.com/warleysr/ankipa";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ r3lphi ];
+  };
+})
diff --git a/pkgs/by-name/an/anki/addons/ankipa/remove-new-languages-check.patch b/pkgs/by-name/an/anki/addons/ankipa/remove-new-languages-check.patch
new file mode 100644
index 000000000000..b4b8d150e797
--- /dev/null
+++ b/pkgs/by-name/an/anki/addons/ankipa/remove-new-languages-check.patch
@@ -0,0 +1,26 @@
+--- a/__init__.py
++++ b/__init__.py
+@@ -25,23 +25,6 @@
+ with open(data_file, "r") as fp:
+     data = json.load(fp)
+ 
+-# Update languages
+-new_languages = update_available_languages(data["languages"])
+-if new_languages:
+-    with open(data_file, "w") as fp:
+-        json.dump(data, fp, indent=4)
+-    from . import showInfo
+-
+-    update_message = (
+-        f"<h3>AnkiPA Update</h3><br> These {len(new_languages)} new languages "
+-        "was added to the addon:<br><br>"
+-    )
+-    for lang in new_languages:
+-        update_message += f"&#x2022; {lang}<br>"
+-    showInfo(update_message)
+-
+-fp.close()
+-
+ # Load HTML template
+ with open(os.path.join(addon, "template.html"), "r") as ft:
+     html_template = ft.read()
