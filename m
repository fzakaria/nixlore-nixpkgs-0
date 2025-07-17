From: "Ananth Bhaskararaman" <antsub@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scraparr: init at 2.2.2
Date: Thu, 17 Jul 2025 14:16:35 +0000
Message-ID: <426115.patch.9de34a798e8b@nixpkgs.nixlore.dev>
In-Reply-To: <426115@nixpkgs.nixlore.dev>
References: <426115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426115/commits/9de34a798e8b7db678f529ef5b779f7a7b80a45f
X-GitHub-Login: ananthb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scraparr/package.nix | 70 ++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/sc/scraparr/package.nix

diff --git a/pkgs/by-name/sc/scraparr/package.nix b/pkgs/by-name/sc/scraparr/package.nix
new file mode 100644
index 000000000000..8b355385d2c0
--- /dev/null
+++ b/pkgs/by-name/sc/scraparr/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "scraparr";
+  version = "2.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "thecfu";
+    repo = "scraparr";
+    tag = "v${version}";
+    hash = "sha256-hU1/0zv4dJ8kHo5MdaJqFF04lpnjQbfxvWQ4IaodIzo=";
+  };
+
+  build-system = with python3.pkgs; [ setuptools ];
+
+  dependencies = with python3.pkgs; ([
+    prometheus-client
+    requests
+    werkzeug
+    python-dateutil
+    pyyaml
+    python-dotenv
+  ]);
+
+  pythonImportsCheck = [ "scraparr" ];
+
+  postPatch = ''
+    substituteInPlace src/scraparr/scraparr.py \
+      --replace-fail 'CONFIG_FILE_LOCATION = "/scraparr/config/config.yaml"' 'CONFIG_FILE_LOCATION = "/etc/scraparr/config.yaml"'
+  '';
+
+  postInstall = ''
+    mkdir -p $out/bin
+    mkdir -p $out/lib/${pname}
+
+    cp -r ./src/scraparr $out/lib/${pname}/
+
+    cat > $out/bin/scraparr << EOF
+    #!${python3.interpreter}
+    import sys
+    sys.path.insert(0, "$out/lib/${pname}")
+    import scraparr.scraparr
+    EOF
+
+    chmod +x $out/bin/scraparr
+
+    wrapProgram $out/bin/scraparr \
+      --prefix PATH : "${lib.makeBinPath dependencies}" \
+      --prefix PYTHONPATH : "$out/${python3.sitePackages}"
+  '';
+
+  meta = {
+    description = "Scraper for Arr applications (Sonarr, Radarr, Lidarr, Prowlarr)";
+    longDescription = ''
+      Scraparr is a Python application designed to scrape and collect data
+      from popular Arr applications such as Sonarr, Radarr, Lidarr, and Prowlarr.
+      It can be used to gather metrics and information about your media libraries
+      and download activities.
+    '';
+    homepage = "https://github.com/thecfu/scraparr";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.unix;
+    mainProgram = "scraparr";
+  };
+}
